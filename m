Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869499;
	b=2sYNOrklN89WekCaNQktTzKcoujdshTzKtUvWZS6HHP7E4vbtUlLm90I77rDr3xQVMqW
	 cKZSS0bIL2X2zVaD7plXU5++YSs0n5DhipT2gQn+crQ7wwB2qPeHY5yMwzlVf2ojcN0GO
	 uRnkcpoPUF0lqq15y92Npu4AJnhrt+5OhQFdwwazILNoWkPbEfcQfdCeSeyVGaNtj2C1s
	 X7zjMLcnzsWc0+Z9irqhsGz8HXVcVt9JJjhdkkPruafyWVZd2NaUr6eXyufGMz+pTEmis
	 iIBVHZEar0w/5+eEVwxpzad3F8jr+0zqQTargnUz4j5AWZvdf0T3P3srbovPUMsDWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeN/YF6aHgp2o88rGOmrhxbkuZ+IBR7ZkHyUnuWjcQM=;
	b=JhPc7rCKW6A0dsgh59U6eWTyp5PBcimOiY7UZHgX3j79wuOacu4rmHzJ0p0K7FqcX9Fw
	 iWc/RCdE+yaNQllYk2hD+yROkYOgnMj6UuopZQdYBLv0hW+lE+bhQ9uhpYZQGe9EsrHUA
	 +sk6hWF02c9zpqg4HQoxgrbUCkb7QAmKSzDRhWBKPaMzuE8dfssl4lnGI9UgNMyLivZJ9
	 CUe2ks//Ad70me3B5vCpffT0R8ptwtUBP6sxu6MeDv+Z0XJyYR/LWmKjV5FCe1oSItkJM
	 6omumvB+c3uD5EEQ8lVQ5UDhs878HmfDe7dY0Zj52P+z2BlZwLPIZxTXrNMnsw+lRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHa0rsh;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B183F606A337
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B183F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHa0rsh
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1798535b3a.3
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869498; x=1798474298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeN/YF6aHgp2o88rGOmrhxbkuZ+IBR7ZkHyUnuWjcQM=;
        b=dsHa0rsh/aDWgvEjMDhEbygyx/Gqilzz4FcWGaWHxFOc6Zd7IekCkonltGElGxQ9sm
         h3yWmV1kbCoO853esjsfKPPGuEZHKwbpNDuPoCiAHcVvpd9scfdWSyMWyX/HE9DJiXU6
         XIR2zlOTzeKLjbFqjjbyDvfhppiw53UyY/eARZ8xkq4uwH1p/jdHGMm3H516ErQHjmAh
         vg/SOGx3EzhQ2+27A8yiJZV5o/ZZuj5urmdPIboXtGxo5SDlIVNAmUBR/r2pnYrnUfRx
         7fSoEFQcf64yiLJ8KgQAyDM1cjhUI8PE8C7fhDGPgM45gJLmceqtyzk7irtQEEOqJKwM
         UfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869498; x=1798474298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeN/YF6aHgp2o88rGOmrhxbkuZ+IBR7ZkHyUnuWjcQM=;
        b=jGoArMw4yJ5BHBLjMBffog/E7eSX3eZDuj2a3M3Du+wANI70a/9e7CLpQHr15SEk0e
         4lwNxzXCLQVvDTZEysjeRftdz1CG/GcVXliPaqHa2J1vt+wLhMG5GnEkqYCEc+l5B/Sm
         KbKDgrS8vMweDX/VraLL+WZsiiFsExArHiLltL2z936oKDraVmaWubdaXEUs002Ymcso
         +3Os7Rk1YtN8ydv8ZruP3b1L1h6PosUTonaxCxCAZ/upfym0+Goek9ycMa7uW37K8b+h
         STPyTsjxcOQqpAuum1RsPuOQKv2roj7BbAIt9CLvsaYY0G41L0VQ3HaMAAqpPOC7gik3
         9HqA==
X-Forwarded-Encrypted: i=1; AL+hErHmTMzDW4sAF4i/fDdupM0cm8sP4Hy4AL7YDFnfRaTx16xJyBT37Wph9zkDSQQLxVseLks=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPGt5uOvbjbYoVEdv6ZGwYCfsjCDExizjt7HscjXoJJwO34qs4
	RHfDbhqRIfJiUtAj80hQyLoSPtb0T66596q8bX7uK7NHxPmxtlLMYWst
X-Gm-Gg: AZFdTZcvjig5Rk/6lAc+o2Jd6ntSlc8dS39hHTfJRGv1nZRM4ENvv8rasKgaHShqvZU
	I0v4csyDCnQxrBOCGFMs99nicIWre/HHBbQQRaxmxK3HxwnvDOhQOXdsbLJ3JFQglP085LXOg2L
	vEtqldOwFjd4WBP9FQqNEZOQ75jbG0VgfKWVISNEpSGtB7yJFjyDF0anL2Wr0KjnV/LT82dMUio
	Gsw2xBFlhSRpqsfHLE97czt90ZnOD+rLQVhjkTqxDZEXQIw/BJaUlsB+530u63xKvwHOmy8PsTw
	8wYtnLBIxK8PprwrrxU9+4ebFBPi/9iFkazD2Pq1m2xo8T+v9k3TJcfgY7Z4NbJ0fVOyKQq6ps6
	mvpj2MrflahGntEAydPlT+nOwlfMFt94fG4kUmMg/Wq/hCVC3vyu0IbarVnX77TqwVnFzOz9lv6
	GQRVI5vb08jcMeMmgEbJvZmTn4fdKwW5VkdUv0kvqkHR/U4zm6rSNYnMyFrmsiACp2gZ3ZrCccv
	hflv2N3cRgN7tPBEN4ng0RdlhF+Fymaff59tVXzjiUNC2jSlYfXTIgsJAHorOO4NLU7ZOYWRs/e
	ffvgS/FNHPxpeW+wAQBp0ksD7TJ98rWsIsOZ5hpwvw5jKUI+LZzh7jWYIa+CKobPVwjVXwAKmOP
	mWOQgdBrDsjOypqHzmm4rm80gDOXVTlYYBsEFEuU8ws0mq5r2bCdAY/bcITOHhM2JE8YICrUqtn
	cdeCQ1yMWvgNXoYKfJfgmFeca85KNyPSCNiRHxtLxEP0VbvZMlAmbiVGG014SJjg==
X-Received: by 2002:a05:6a00:3d0a:b0:8e2:ea7:b78e with SMTP id d2e1a72fcca58-8f245ecf8c9mr5599645b3a.3.1797869497832;
        Mon, 21 Dec 2026 08:11:37 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:37 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 0/9] hazptrtorture: Fix setup and teardown, add coverage checks
Date: Tue, 22 Dec 2026 00:11:14 +0800
Message-ID: <20261221161123.1111643-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Paul,

A one-second writer-only hazptrtorture run reported SUCCESS after
publishing just one object.  With no old object to wait for, the
writer never called hazptr_synchronize().

The writer now has to complete at least one such call.  If readers
are enabled too, at least one must sample a published object.

This series reworks the tests from my November 4 posting [1].
It can be applied independently of shared scanning.

[1] https://lore.kernel.org/r/20261104165504.2430480-1-kunwu.chan@gmail.com

Thanks,
Kunwu

---
Changes since November 4

- Patches 1-6 are new.  They fix setup and teardown bugs and add
  the two coverage checks.
- Patch 7 (04/28) forces both the inline attempt and the retry
  to bypass per-CPU slots when the debug option is enabled.
- Patch 8 (07/28) documents @addr as the value returned by
  hazptr_acquire() and updates the Fixes tag.
- Patch 9 (08-11/28) replaces the extra configs and hazptr.sh
  with kvm.sh examples using PREEMPT, --bootargs and --kconfig,
  as you suggested.
- I dropped wq_churn along with the lockdep conversion it tested.


The example in patch 9 checks locking in the hazard-pointer 
overflow path.

Before rebasing, I reran the writer-only test on four x86-64
vCPUs under QEMU TCG.  The one-second run failed as expected
and an eight-second run passed.
 
Kunwu Chan (9):
  hazptrtorture: Report setup failures in the verdict
  hazptrtorture: Check reader task array allocation
  hazptrtorture: Free the reader's private context on exit
  hazptrtorture: Stop the statistics thread before the writer
  hazptrtorture: Require a completed writer synchronization
  hazptrtorture: Require a reader to sample a published object
  hazptr: Add a debug option to force overflow-slot acquisition
  hazptr: Fix kernel-doc for hazptr_release()
  rcutorture: Document directed hazptrtorture runs with PREEMPT

 Documentation/RCU/torture.rst                 | 80 +++++++++++++++++++
 .../admin-guide/kernel-parameters.txt         |  7 +-
 include/linux/hazptr.h                        |  4 +-
 kernel/rcu/Kconfig.debug                      | 10 +++
 kernel/rcu/hazptrtorture.c                    | 47 ++++++++---
 .../selftests/rcutorture/bin/torture.sh       |  1 +
 6 files changed, 134 insertions(+), 15 deletions(-)


base-commit: bde38f05dfb2e944767d02a3e1d3cf9a916cf4d1
-- 
2.43.0

