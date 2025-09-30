import { NextResponse } from 'next/server';

export async function GET() {
  try {
    const checks: any = {
      server: true,
      timestamp: new Date().toISOString(),
      environment: {
        E2B_API_KEY: !!process.env.E2B_API_KEY,
        FIRECRAWL_API_KEY: !!process.env.FIRECRAWL_API_KEY,
        OPENAI_API_KEY: !!process.env.OPENAI_API_KEY,
        NODE_ENV: process.env.NODE_ENV
      },
      apiKeys: {
        E2B: process.env.E2B_API_KEY ? 'Configured' : 'Missing',
        Firecrawl: process.env.FIRECRAWL_API_KEY ? 'Configured' : 'Missing',
        OpenAI: process.env.OPENAI_API_KEY ? 'Configured' : 'Missing',
        Groq: process.env.GROQ_API_KEY ? 'Configured' : 'Missing',
        Google: process.env.GOOGLE_API_KEY ? 'Configured' : 'Missing'
      }
    };

    // Test E2B connectivity
    if (process.env.E2B_API_KEY) {
      try {
        const e2bResponse = await fetch('https://api.e2b.dev/sandboxes', {
          headers: {
            'Authorization': `Bearer ${process.env.E2B_API_KEY}`,
            'Content-Type': 'application/json'
          }
        });
        checks.e2b = {
          status: e2bResponse.status,
          accessible: e2bResponse.ok
        };
      } catch (error: any) {
        checks.e2b = {
          status: 'error',
          error: error?.message || 'Unknown error',
          accessible: false
        };
      }
    }

    return NextResponse.json({
      success: true,
      checks,
      message: 'Health check completed'
    });
  } catch (error: any) {
    console.error('Health check error:', error);
    return NextResponse.json({
      success: false,
      error: error?.message || 'Unknown error',
      timestamp: new Date().toISOString()
    }, { status: 500 });
  }
}
