Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001313;
	b=n3vXTV5x4AhXodOSrzE+48KEh83qSUsFsxq93SihktotzOPdYeJHjrYdnSD1Y13eY1iY
	 5myUj9oMAzrcU6EY1Z0nNtZg0vFEKJNLd1RV3a1bbgI8E+SZSBMyQ5LF/dYiemrQqhHJd
	 wJExG98Q4VxplWKzrsr/yRHEnYwbTdjxSvpb/4A9osST902l3RlEgikOZYFdUZMD0Gbma
	 9SzTVWASSffhfcQRlTLXDxUp+M7OCS9TVQYAu7wlOqtdPxNgFHMqRFmM2GQSZJBwNxDbU
	 RDPmjh2f2vlFpFvIoS1z/jHgtDznhc4YmkTh/hTj7pBbdV4yXYRMr7auTPdJVNTxRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001313;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4ir3M70F9fxQTUsRaxsndbZcTsxcp98H7IN+WlPYhGY=;
	b=cdW2FtaGzNBB46d+UKcHi06xr1C+WlXUAtlLoTPHTRvn2E1v5DXY8QjiO0/KhMsGVt/k
	 /hzeL6GtQhtsxLuSIaMhWngxfEz0JSu5KtUnfnHvE0Fo/cxsnahK0rP80GW/4a76yVAq/
	 u+uBcW5S6uHWjFhTJOQXtd0JWw0NEWF973m3VNJMkGmfE4YKkV2D5QXaDpyilKTnSBFan
	 IHu5yk/HbQc9mGqVKsllG4E9LfzhyMC7FBdgr5wLjtheshTlO4ycl8DZxHKZ/EmJB8lmx
	 CKcExcgBnVuGcU2j70QfRpFuroXorF6yUvxj3mdpss2OFUztIOtCR994n5uTIFsWjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=S5sfL8yp;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5F3606A327
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 15:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=S5sfL8yp
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=crcAMkLMgJt9sMBMguiKzDOJLBphR/vt7NPrIt8N4CA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797001310; v=1; x=1797606110;
 b=S5sfL8ypxwjMCmRbPk/f8/eoBq6hY1j++1GbiQiT4OXWjlR9g83S6u89xroA83KuzPxwI/zz
 t1Su8EkcWchi/w6UnK05sc+RBjQcF1kDdMgzGoIfESP77V6AGSxnLEJjzffW7uUd0qfcy3qEPit
 gOISLVnwhYY73mFO0x7nMNhdGqGqu97HeqQ1kXdfbi8wVs6Rv5Dlwi7M7+WA/1HXSixGOyd/pJV
 K4R/MANfvUHOoGnzpbUkupVUIzHKMoGRR6h23LORUFgDv0XkcWlMWMZOC2vy7wLJNEX/zuMoPW9
 yEB7BwkPcHvl2EDqTdRoFSSHc6oJYf6lkvxAA6bY3rrew==
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4db2371bfb567145;
	Fri, 11 Dec 2026 15:01:50 +0000
X-Mizu-Trace-ID: 4db2371bfb567145
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 23:01:45 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Bruce Song <xiongwei.song@linux.dev>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	boqun@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, paulmck@kernel.org,
	linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axwQWXMzXkazjF1G@wyuan.org>
References: <20261208140348.8057-1-xiongwei.song@linux.dev>
 <20261208140348.8057-3-xiongwei.song@linux.dev>
 <eb400ef1-3151-4055-8b51-ebb9f8221cad@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <eb400ef1-3151-4055-8b51-ebb9f8221cad@linux.dev>

On Fri, Dec 11, 2026 at 09:06:13PM +0800, Bruce Song wrote:
> Hi Dongliang, Weijie, Boqun,
> 
> Any comments for this version?  Any input would be appreciated!

Hi Xiongwei,

I've noticed your reroll days ago, but sadly I'm not familiar with this
part so actually I don't think my comments would be useful, therefore
I'm also here to see comments from others.

Or please bear with my nitpicking about the trivial things then,

> On 12/8/2026 10:03 PM, xiongwei.song@linux.dev wrote:
> > From: Xiongwei Song <xiongwei.song@linux.dev>
> > 
> > Translate .../RCU/whatisRCU.rst into Chinese.
> > 
> > Update the translation through commit b3eb16109ae1
> > ("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")

Sorry I didn't check here so carefully before, just take a closer look
now. Commit b3eb16109ae1 ("doc: Update stallwarn.rst based on RCU Tasks
Trace as SRCU") by Paul E. McKenney only touches RCU/stallwarn.rst, not
RCU/whatisRCU.rst. But you mark this commit here, so I'm afraid it will
make our script (tools/docs/checktransupdate.py) complain, or make
mistakes, since the script is not that robust.

For the other parts of this series, I'll try to go through them in
these two days, though I don't think I can give some good points.

But please note that Chinese-doc-7.5 has been tagged and passed to the
upstream, so..

Thanks!

> > Signed-off-by: Xiongwei Song <xiongwei.song@linux.dev>
> > ---
> >   .../translations/zh_CN/RCU/index.rst          |    3 +-
> >   .../translations/zh_CN/RCU/whatisRCU.rst      | 1213 +++++++++++++++++
> >   2 files changed, 1215 insertions(+), 1 deletion(-)
> >   create mode 100644 Documentation/translations/zh_CN/RCU/whatisRCU.rst
