Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.19.1.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214873;
	b=RVlukXnC2bnHqse/rQkmeNiHSB2BA89dfHU/6oEugXpoxMTJRd/yC9oh7UaEq92aB73X
	 LdaMBPPoDfn0VZI5EE+cph7a5mnZKdaM29p2Owt+oBNU5UzuD6IFUbZoUxi5bFHVe/Ag5
	 IdOWoVhMrFiX+NcyTBZNm1jKKcY3tI5ZJmk4XhTNg/aLJaYwBkJ8Zwy0PbM6/Uf5pNRVp
	 +fHl/gwCKaqK/ti1IzsPgrJqzANuMfhspb9y9s2BIPfpyGKqGSMSjL7ZDsnFw08OdPeyo
	 9qJWudBQBbm+aq19ff0H/f5dXP7kQ5fIgZ1LN0kb9sYYhRfAKxtVhyRLUXFdmGcP8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214873;
	h=DMARC-Filter:Received:X-Spam-Status:X-Spam-Tests:Received:
	 Received-SPF:Message-ID:Date:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-PPP-Vhost:
	 X-Virus-Scanned:X-Virus-Status;
	bh=wTybRKRoeVk4btxnzt09cXCgRM/HFQyklK37hOMqywc=;
	b=efXycuqv/kzdCGaDBzOWKfCrd8cxIZB7hcLce/oZSBUHIKCU86oquC3it/7IFeuZDMgl
	 OGkqjSlKxQ8LiUeNIX2ejy1GUNEksNrLlhaTtwG0CIP1xeEM9bPKDxBgrw6pxCwQfFbW9
	 Fup90eWVqaVsHhiKRYtNN5dkQHlTXSU7Z/BDZJGg1Vg+pnepByyDhP6DWnQBf1ZqjPLFa
	 bC28252z9IJ85Lm/d819F+is2VxfKI7qYog8W8C8+T+XWo9anX/17ZFZruPJy8sH+4E37
	 nMAzu9PyiNDmMsigjKPnXusT2MJiIcN3pm+X7hRJtQSDbUz5eyg9rgXb8ERhJrSKLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=11110b.de;
	spf=pass smtp.mailfrom=11110b.de;
	arc=none smtp.remote-ip=84.19.1.230
Received: from sm-r-011-dus.org-dns.com (sm-r-011-dus.org-dns.com [84.19.1.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C89606A320
	for <rcu@vger.kernel.org>; Fri, 25 Dec 2026 16:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C89606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=11110b.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=11110b.de
Received: from smarthost-dus.org-dns.com (localhost [127.0.0.1])
	by smarthost-dus.org-dns.com (Postfix) with ESMTP id 1EDF8A4992
	for <rcu@vger.kernel.org>; Fri, 25 Dec 2026 17:07:44 +0100 (CET)
X-Spam-Tests: AWL=0.464,BAYES_40=-0.001,DMARC_NONE=0.1,
	RCVD_IN_HOSTKARMA_BL=1.5,SPF_HELO_PASS=-0.001
Received: from ha01s029.org-dns.com (ha01s029.org-dns.com [62.108.32.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by smarthost-dus.org-dns.com (Postfix) with ESMTPS id A7D69A4878;
	Fri, 25 Dec 2026 17:07:42 +0100 (CET)
Authentication-Results: ha01s029.org-dns.com;
        spf=pass (sender IP is 92.206.49.73) smtp.mailfrom=s@11110b.de smtp.helo=[10.0.0.30]
Received-SPF: pass (ha01s029.org-dns.com: connection is authenticated)
Message-ID: <0729fb71-dfca-424e-a0de-0355700c2962@11110b.de>
Date: Fri, 25 Dec 2026 17:07:41 +0100
Subject: Re: [REGRESSION] 6.1.191-rt71: boot hang on uniprocessor PREEMPT_RT
 after "rcu: Fix rcu_read_unlock() deadloop due to IRQ work"
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
 rcu@vger.kernel.org, linux-rt-users@vger.kernel.org
Cc: regressions@lists.linux.dev, Joel Fernandes <joelagnelf@nvidia.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Boqun Feng <boqun.feng@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de>
 <2026-12-24-1-daily-reply-0001@kernel.org>
Content-Language: de-DE
From: =?UTF-8?Q?Sebastian_Drey=C3=9Fig?= <s@11110b.de>
In-Reply-To: <2026-12-24-1-daily-reply-0001@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179821486016.874407.5742003535865639913@ha01s029.org-dns.com>
X-PPP-Vhost: 11110b.de
X-Virus-Scanned: clamav-milter 1.4.6 at smarthost-dus
X-Virus-Status: Clean
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026, Sasha Levin wrote:
 > It is missing its follow-up, "rcu: Fix racy re-initialization of irq_work
 > causing hangs". Takuo Koguchi posted a 6.1 backport of it:
 >
 >  https://lore.kernel.org/stable/20261224022416.30554-1-takuo.koguchi.sw@hitachi.com/
 >
 > Queued for 6.1, thanks. Could you check that it fixes the hang on your
 > board?

Yes, it fixes it. 6.1.195-rt75 plus the queued backport (and without our
revert) boots on the uniprocessor SAMA5D4 board: one boot from a test
loader, then 10 reboots and 10 full system reboots in a row with the
board's application running, no hang and no RCU warnings. Before, every
boot of 6.1.191-rt71 .. 6.1.195-rt75 hung within 3 seconds.

The same patch on our quad-core i.MX6 board (same 6.1.195-rt75 source,
CONFIG_SMP=y) boots and runs normally as well (6 boots).

Tested-by: Sebastian Dreyssig <s@11110b.de>

Thanks to you, Frederic and Takuo for the quick help.

Sebastian

