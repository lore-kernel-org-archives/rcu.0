Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811413;
	b=fSu1FIlRqYRxTwNo/PcO+3UUZno3zNEqKzV+WJZ5r8tiytnQAGxcZPyhNrAHNbl4oW1o
	 RGHBAAJxJnQTY9De+hojwoydHx1PkXNFjw3QEcK2SzXJ2twFAvEmFItb8J5r75A6vprm2
	 PhXKg2+Zk5wsfU+vPRlMSunoBCRugwT0OCT6zlZrfaISEVBAg8FBhrAr3xvfyBAO2y/gi
	 ICfvn7dIYyLRvEON7mH2MvF0H/lFYJMFzncsGl8woPEyo2E7oUqSTejBc71yA/6UyIrFb
	 0lWOPXpNKy8EWNCdRz33s7nF9huiqSLFkJMbXjf/sJxqUgNtHYh1QfAqLPhO+7WDreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811413;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=f+cxJpbaqHBIL//buM08F6dFf1RKV3FwYq2A1hLSkcysbWe7BkV18+80sMKkJTxkkEBx
	 TPVSDWFQ2UOqPUc9Al/mIYoJOltc1HmKBE4KNv/ntFDtPBGwK2CFncaYifS/hK30As0pO
	 1FqoWGvto+811ixOpcggdDFGrV4+bsoNuCa3nesNt8mNBSTZ963RYWgGnt3STOrEScRRA
	 YVUc+/5bDOjnKxgm82V2fo28D+mJE9IkdBpE1k6bEImCNKt8+IyF/RxOi77T7ClhxrUVP
	 qJUFVt+4D4zBirKrcJRp6uukkAluhKQK6Y9fCSfsYrHGA/3p6TBaRHXGvILYSYz2ZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BPicDk0Y;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95D2606A31D
	for <rcu@vger.kernel.org>; Wed,  9 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BPicDk0Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811412;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Jzk6uWOI3ckulXMdR0DxUAtsYUtKHh8BATtif1VQBKE=;
	b=BPicDk0YpbhWH7dbPYsYOLRCFpwrQbrAfqZaDH9tbs0/z/oXSXZ6BJeRMQKcYb4S
	aO/54YWoGy9j8SiLuC1ltocWQHxq/8Oc56PpSmGT2wIyXDOJh6GuVeUzNXzj7AKrs+j
	6c9nzbF1XgxgJDDwP1uPGPjjaZ4sjBFb9YGCcHRA=
From: Customer Billing <support@mslogicmx.net>
To: rcu@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4e51ad-dad7094c-b811-4572-aac3-884de67c6ee4-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:16:51 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8C
