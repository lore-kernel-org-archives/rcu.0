Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811621;
	b=nnLkHQ3bYfmSfGvfoDF0tOj3wsqpU+opOUtk3x9BZY91KRLKmn14BIyBvxggZQJnwe5l
	 upx8E6Lvdqc9mEe4+I3mBIgy4oMP9BRs3Fgc/vSK9uVDi3pE0mTvxXqUkcRwqd1Xz0JG/
	 0AgZov2887jnqUf8f+9JxVFiyEihWOKdB9/hG1L98iyixnb5UU/EiyQlPYOFxlB8PoQ6m
	 l8yk+x66xuw9fFHTYweqvRYB8CTsJkj+3jGzVX4Yc2NecNY2cuw9w0FmzEBnu19xmpgx5
	 NYdcc53KNOiE3yX5csv80hElai90DSoI2CcGIDLjIyhWJ5CPrl2eC8vyIFeWFTwbwbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811621;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IBFzhtGLchUUCW0N/0elOSlBE/fekZYblEZn/D4yCb4=;
	b=SlmbLX9Db+Yat7LA8SHqxpi/0VGVrit57k/ly1aON//3MZ0nxB7wJzcD9MxGLgBDr2wo
	 j0/6b2ROstn9cnWtw6S/5P/FpKXg7lVjBBHuBHw9kJ8rz4lHYLQa23D39sdAvPHj9s7ej
	 5swqkxOuMtm7SWfm4a4iPFR/ijH6L8bAcFGtrRYFJoQOQs+ty3e+peyucQrJ9PBGmUUz9
	 CEexiRTSO2yTCv4pdE7Dc206Jg8slqdqMsP9R1H+FBJG0fcAh5d7eVMOh4Lce3Q4tsQcr
	 zdkRCubl2H2S9lXE9q3wGajQQI0sAA7/2lZMLdwSDUltEA8hNdteKKLu8+XvZ/i5G9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPPwYRuQ;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB14606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 00:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vPPwYRuQ
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rCvzTxrx7hDKo+mlf0AlUOEeVCM5/d6PaVXUgeqwO38=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797811617; v=1; x=1798416417;
 b=vPPwYRuQM/O2Ct8InQdvvhEiQ6SS5f9udG+cqLkqmDVcvhO6qQLXUNzQfSaDyEtoGMMpTcP9
 XiZcshpU/kecjhx+jHIVJxh75Uz4BXOhCAg1FCQyN2jRXxpcu4lb7gDgFjQ5g7mAtWY8xA1X4C5
 Gkst4F1UAEIXWSlGuvtCy5sc=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 76cc9a870bfe7417;
	Mon, 21 Dec 2026 00:06:57 +0000
X-Mizu-Trace-ID: 76cc9a870bfe7417
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 00:06:56 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: mikhail.v.gavrilov@gmail.com
CC: boqun@kernel.org, frederic@kernel.org, jiangshanlai@gmail.com,
 joelagnelf@nvidia.com, josh@joshtriplett.org, mathieu.desnoyers@efficios.com,
 neeraj.upadhyay@kernel.org, paulmck@kernel.org, qiang.zhang@linux.dev,
 rcu@vger.kernel.org, rostedt@goodmis.org, urezki@gmail.com
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
Message-ID: <4038BCE9-5094-4CB4-885E-C1F2415E8FD2@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

>[why]

No. Please don't do that to the description.

>[how]

Ditto.


> +			/*
> +			 * A callback flood can raise bl to 10000.  Check for
> +			 * rescheduling every 32 callbacks even before bl.
> +			 */
> +			if (count >= bl && !is_idle_task(current))
> +				break;
> +			if ((count >= bl || !(count & 31)) && need_resched())
> +				break;

I think the comment is too much in my opinion, how's this for fit?

			/* dont let big bl delay a task that wants this cpu */
			


--- Thanks!
