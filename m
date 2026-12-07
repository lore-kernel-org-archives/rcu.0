Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649240;
	b=dF6N6ESCvuv6JeM5kNRbvOLM9skQrThU2fr25lYlKKdiR2xK19bMK9TkwjV0RzK6/Fqe
	 4QMXbbS9iNCoqNXLDonZHmMSNYmsquEXbrKNXrfDDsiZhmZVuVMeLnZMgDxPWVSKzgW8s
	 kNjZfAylmvfYqitqBCRZPaAaNQ7THSeQ48JaXaJ4fx9RXL2kwjbck4LzXSO9+j4KvBt1V
	 0cDLH0wA4XgiD+kfZ9dhT7anEceO6O7ABR7mjMYt1AG49LqIkR+aoju/HASX/jJ8UeGkR
	 lSdK4BbG7HKwoIbKsYkMHxFfJowkamib6aNlaL93go2G8SDXeKQlkHogrcfK+diS3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649240;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LqHy8sHH4GYEWpghlqu9aVURmFSyG8npBdZVLfiK8P8=;
	b=pqqdTRsJT4D98/GkmI+Dw7CskYlnDWCZi8+AyIw2XrS+YaoJ+cNu7Z+c3pHipm5GcpbC
	 ls0KXI+rlgQb63duJ/AJks2qXIfHBiJGjnt95dQiLgrAcbI61B0y2SFY90FReH8f/4hEC
	 QNd+/xIPiW0PZwfcF2elGnfyle8KgTAWaFbDoteaFAE0PF5MOjyD9yvib/p5Z4BHV7H/u
	 44cww/Bk8TOtXZWmjeEdHSd9mymkANIq6pXlNRTlJi32r4zaCX7j5d7tHymq6iRPp0arr
	 rObWe+IWUlV2MI3HlVLHh3nRsBfrvggomPSx8X3IhbVk9q2oAwXSwOq5ND32zwhwrRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=JiigGNzr;
	arc=none smtp.remote-ip=95.215.58.170
Received: from mta1.migadu.com (out-170.mta1.migadu.com [95.215.58.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFA0606A32D
	for <rcu@vger.kernel.org>; Mon,  7 Dec 2026 13:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=JiigGNzr
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7ADIrx1wqab5cECGvEnxY0R5RQxU0ySBEhP2GHSJuNo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796649238; v=1; x=1797254038;
 b=JiigGNzrBHcuEng+B5mesUQ+BK5viFQNmCvIpCukrovMP0GbVwgzhKSyEmKCdCOEnV65IAsH
 XeNllu1J0fkCxmazlgyKEAJsJq4ozx+bB6qoj/5Of8mNImkMQQ35b120ZvpqXQ8I5IMaHxA280p
 3QBFtN77+fTrEPnFdRj5TGCNsK0JApVw6u6Y+MmGmiqbxepajlWKsQ87spXN+xZS1dJRioLTBXo
 y0djPIm+wGa/TTGSdqCOf9k+ZzFGsvpa2DXMXXrO2k6oMKswW+NOcPm7ThQPWNQ/CT5SxkHsSDH
 AYalfXPnOxpZ0e2eK3Oin1ZVf5UYyoWSfUTo4zUzIiBUA==
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46e9ae6212b02730;
	Mon, 07 Dec 2026 13:13:58 +0000
X-Mizu-Trace-ID: 46e9ae6212b02730
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 21:13:54 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Bruce Song <xiongwei.song@linux.dev>
Cc: Boqun Feng <boqun@kernel.org>, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, paulmck@kernel.org,
	linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axaxEihGVnbdaSfF@wyuan.org>
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>
 <axZaronCRlHyYms3@wyuan.org>
 <b52d9a07-0781-4d8a-a849-2654abd11b5d@linux.dev>
 <axavUfM1wwneirw5@wyuan.org>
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
In-Reply-To: <axavUfM1wwneirw5@wyuan.org>

On Mon, Dec 07, 2026 at 09:06:29PM +0800, Weijie Yuan wrote:
> On Mon, Dec 07, 2026 at 08:57:56PM +0800, Bruce Song wrote:
> 
> > > By the way, please remove the following part below while at it, see
> > > commit 644fa4ac4115 ("docs/zh_CN: remove Translator field in header
> > > template") as per guidance from Jon Corbet.
> > 
> > Thank you for sharing this. But I can't find the commit number from
> > upstream, am I missing somthing?
> 
> Ah, it's temporarily only in Alex's tree now:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67
> 
> We try to make the Chinese-doc related work be based on Alex's tree,
> to prevent conflicts. Because we usually pass them to Jon Corbet every
> merge window. So there's some delay compared with mainline, but I think
> linux-next would include those newly added commits in Alex's tree
> regularly.

Ah, okay, just checked, alexs/linux.git is not in the Next/Trees list of
linux-next, so please refer to Alex's tree as the base.

Thanks.
