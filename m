Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166893;
	b=pZToJFfVeqJMJ2Wix1eOmtUqvD05a8SDAXsMnYHYrXQMrDStAtRkVu5BWa+S1qtrN+aM
	 FI2a1pPDS5a0CEBGmrX9XcY3ND8y2kD0ExjgXEZJShX2+q7z5cb0tuGlRs25xMvT1yx7q
	 AE0QSkB78GKQ5IDmJdAVYIK+WftbFzZxqOARiWHlzbrr1WddEMrbTQKyLSvizsqIPocsd
	 dTk4uyLkaYPKKinhJdqHjsTlJD5bGolzvLBATBh8kicM26jXenRAFOqb29sq2+EpuqzUz
	 rXW6nirHqZcOSIac11Z6fk8QWCJGHKevd1toFHAVteKpR+CTIxM15bnbfaWNElVKUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166893;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rsTQ+XfKneXf7kVpVPT9xGNe9+Qa0da+1VYJam1mSN0=;
	b=SdBCMcjsXmEI6DWPz5Ijf42JHOE2EsMi517U8sIA8mkCXHvLTdHOTvGwfZ3ubz74zyTE
	 QE0R+YG7UBqLwjpeGTAmgR7J91Rs3UTZ3+EebWv1Y1FqzsgNZr/W7RAiUbR9yQalXqWJJ
	 4obA9dznLv5M8luTvqVgYJeHwLyoH0Si1p5dNjZSb9mXwcTWctsZZe0+WtwcBRMqU6P9r
	 vFiFbveceUkzSo65kel/m5vKpq/Az+Id1FwssSNcJuQYsnelKq9a8/Zu80FUI49Y2Jx3W
	 tB7TDdWEXWBDvCBDgWl8jpQiy6fNHRi6hIPADYPd1IpJwEcagpD2NVPX5oNW5vB74SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jkD5Pdra;
	arc=none smtp.remote-ip=95.215.58.231
Received: from mta1.migadu.com (out-231.mta1.migadu.com [95.215.58.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B1D606A327
	for <rcu@vger.kernel.org>; Sun, 13 Dec 2026 13:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jkD5Pdra
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZUaN2pAFH0rkyqnlRKDuFCJcBoenrhsnBlPW5sHE6h0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797166885; v=1; x=1797771685;
 b=jkD5PdratLfzyBNlp7AsF5s11jj17sCUdUddvArOSliR7QAXosSxNSfRkIYVItwME5iPRdna
 VTW3041JxNV6hVFNmA8DgrvPV01tbzJZBkhb1hAgUU93GJfHR5gn6qc36qwtUnJSgyaNSFG29k2
 8AjdkABuzjuqP5+rdk7IP6Uw=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 69c0e78e286c8cc3;
	Sun, 13 Dec 2026 13:01:25 +0000
X-Mizu-Trace-ID: 69c0e78e286c8cc3
X-Migadu-Flow: FLOW_OUT
Message-ID: <558cce8d-b884-47e1-8b28-0fcd0e335d69@linux.dev>
Date: Sun, 13 Dec 2026 21:01:24 +0800
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
To: Weijie Yuan <wy@wyuan.org>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
 boqun@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, paulmck@kernel.org, linux-doc@vger.kernel.org,
 rcu@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208140348.8057-1-xiongwei.song@linux.dev>
 <20261208140348.8057-3-xiongwei.song@linux.dev>
 <eb400ef1-3151-4055-8b51-ebb9f8221cad@linux.dev> <axwQWXMzXkazjF1G@wyuan.org>
From: Bruce Song <xiongwei.song@linux.dev>
In-Reply-To: <axwQWXMzXkazjF1G@wyuan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/2026 11:01 PM, Weijie Yuan wrote:
> On Fri, Dec 11, 2026 at 09:06:13PM +0800, Bruce Song wrote:
>> Hi Dongliang, Weijie, Boqun,
>>
>> Any comments for this version?  Any input would be appreciated!
> 
> Hi Xiongwei,
> 
> I've noticed your reroll days ago, but sadly I'm not familiar with this
> part so actually I don't think my comments would be useful, therefore
> I'm also here to see comments from others.
> 
> Or please bear with my nitpicking about the trivial things then,

Any comments would be helpful for me.

> 
>> On 12/8/2026 10:03 PM, xiongwei.song@linux.dev wrote:
>>> From: Xiongwei Song <xiongwei.song@linux.dev>
>>>
>>> Translate .../RCU/whatisRCU.rst into Chinese.
>>>
>>> Update the translation through commit b3eb16109ae1
>>> ("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")
> 
> Sorry I didn't check here so carefully before, just take a closer look
> now. Commit b3eb16109ae1 ("doc: Update stallwarn.rst based on RCU Tasks
> Trace as SRCU") by Paul E. McKenney only touches RCU/stallwarn.rst, not
> RCU/whatisRCU.rst. But you mark this commit here, so I'm afraid it will
> make our script (tools/docs/checktransupdate.py) complain, or make
> mistakes, since the script is not that robust.

Thanks for the info. Yes, I used the head of Documentation/RCU here. If 
it's not connect, I will change the commit into the head of 
Documentation/RCU/whatisRCU.rst.

> 
> For the other parts of this series, I'll try to go through them in
> these two days, though I don't think I can give some good points.

No problem.

> 
> But please note that Chinese-doc-7.5 has been tagged and passed to the
> upstream, so..

Ok, got it.

Thank you for the help, Weijie. Looking forward to your comments.

Regards,
Xiongwei

