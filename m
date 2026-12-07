Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649132;
	b=u5bVr+I6cgmzZs4FYvhsQl+/D+JrSubDzTnipSTuZf2tYllHAwLccEC9/zVbaWKpfVIo
	 qEmkHbWAhrudNs9Lxqe538fhXjv887bhp281WJWFtAn+S1KyEKgolKPb9cdQODs+cL2r8
	 z8o5zW7WgASwpEH6ZzzkOjdGyUGbrx0cOI8BQ4hsxlGCnefpTMReQfIBgMt8kL3dptS0h
	 Zd8aDR/49xAQFV375EAjIwnFeaNBhj5bHSxz2ikA97W7OpngR+L+nCTLvT2IjDV0VWt/4
	 mSlUINrh/OK14kDilqPQZ2BrcOILnyTvUkGCOLq7JII2SqCGMH/xtvoMY+8pulRGvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649132;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wu5VzZ5fIxdj4Xx1FUYESPwVxTpGX+yNXeGa0Xm8qnU=;
	b=Us4vFAZdXXLzuZFc9DpsKVbQOtpmmSjGO+gQrCtCF9HK+S4apwkKsqkeskeJWvX53PpC
	 3amv+WSa2i0oCoDafjh6tsZrz/LbFjKRC6qXbe7+0atvnw/vruk01D+6C7Oo/aNej3WAk
	 hGYiV1e+U8MosEQvkaLiDkTjc0PhFp6vzSN7ltGNZWsrw2D7H1hz/TcrlSnL+wLJNnrz+
	 tVSzpYabMU2D+PDadLmcd93v1UDwb9HmUoN4/L6tg3nP1PVozPLBkcsAIzDJ3J2kLmHc7
	 QACex5uqaFejGE2mR6xdJSQWHFJbXJSeC9zQ3mWjEDVGnkiYHoi2zbjD0iZNN12zgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XkmZMvzc;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85A6606A31D
	for <rcu@vger.kernel.org>; Mon,  7 Dec 2026 13:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XkmZMvzc
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Xd+PpccRNZUXR9406plU7vipLxJqJUgMHttcSwk/8Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796649129; v=1; x=1797253929;
 b=XkmZMvzca60TOocADnNfzpWHqZLzKdqwlDBsf7Sxgnyr/I4WJpJN9yNTwCmbbz4I2zA+eDLI
 2/oBsXY24Jwhi2xTeoWYl7HoRD6aEAb/DRUGzp5eVDc7VFc2sQfPGnUH6jNqlQ1ZAyghBhcpDcv
 oMmFVJxwXLUfxO9PN+sAEhm4=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 80edd5d6865569c5;
	Mon, 07 Dec 2026 13:12:09 +0000
X-Mizu-Trace-ID: 80edd5d6865569c5
X-Migadu-Flow: FLOW_OUT
Message-ID: <30e8fd1a-e4a7-4b6c-bedb-7dd6104c0a2d@linux.dev>
Date: Mon, 7 Dec 2026 21:11:08 +0800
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
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
To: Weijie Yuan <wy@wyuan.org>
Cc: Boqun Feng <boqun@kernel.org>, alexs@kernel.org, si.yanteng@linux.dev,
 dzm91@hust.edu.cn, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, paulmck@kernel.org, linux-doc@vger.kernel.org,
 rcu@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev> <axZaronCRlHyYms3@wyuan.org>
 <b52d9a07-0781-4d8a-a849-2654abd11b5d@linux.dev> <axavUfM1wwneirw5@wyuan.org>
From: Bruce Song <xiongwei.song@linux.dev>
In-Reply-To: <axavUfM1wwneirw5@wyuan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/2026 9:06 PM, Weijie Yuan wrote:
> On Mon, Dec 07, 2026 at 08:57:56PM +0800, Bruce Song wrote:
> 
>>> By the way, please remove the following part below while at it, see
>>> commit 644fa4ac4115 ("docs/zh_CN: remove Translator field in header
>>> template") as per guidance from Jon Corbet.
>>
>> Thank you for sharing this. But I can't find the commit number from
>> upstream, am I missing somthing?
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

Thank you for the help, Waijie. I will take your suggestion in the next 
version.

Regards,
Xiongwei

