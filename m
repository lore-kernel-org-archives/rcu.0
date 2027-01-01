Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827811;
	b=4+SLWIJWFxpc2r0AJ5n3uTRaKmAVvmFDjiQP/AyL0TcrV1jf1f/mTFxqLT5Oa5ua0Grl
	 5pZhELxCAnAKd3EW7YUWRH17jbRsERx9r3vnVMw+tPodj8kBKAVibZ1O0SHglVJIElTem
	 U/FDREhEMdeJp4abhcHJSXNO0nWqh1+EEg0fHtzjUm77om6uIr+rsVWBkSD8dM0NSFLT7
	 cVj0tEuFyV34l3tsNGvk6f/UWiK2G1uCbl7V1sJOjqPfa3KWnbVKb1zTZYBLGEA2kxn64
	 ASMWqKk97gigSr8v0ZMrG4bz7w5tV0OOE/FhkROosK48iGMiCY4Y5TXK6/G3fjQE9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
	b=YjbE8ZhEMca1ya8sdrs13S1Fd0QROBxOa2mvPR2VXK+W7q0Bg9alV2epT3FJWGLYIF73
	 WzRsSogNwkY0wrloJYVGR5TLfTd80rb2s525vYT7GByqVoTAir37WLBenCHUUMKfyT9Sn
	 6GApeV7ZPYBoF6rWgXEvYZ2wkFQH9PKUilnWnbsWf61jLJwz0l6aUzqEBtV37glfHp9m/
	 sTEiLmtOjGWeiDzwHN3Ie5Hm6tyFBCDbNWkiiJAg0F1RxzNN2YZGw4jmke9oHMKzmsfp1
	 +ds80UiSy1VBVkZgJfhUfC20D92uxhmBUFUDZRCxtVMP9IxpYkITM4UlUHvMvP2IYXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGfNXLi+;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22F2606A69B
	for <rcu@vger.kernel.org>; Fri,  1 Jan 2027 18:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22F2606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGfNXLi+
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so4768c88.1
        for <rcu@vger.kernel.org>; Fri, 01 Jan 2027 10:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827810; x=1799432610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
        b=GGfNXLi+kqoTxvDiNK07unxSWw/B17ikoUpaE5zHJR91Eap1eEh5dTY+CkC4sRoJfd
         WL1gZYuJ5jHdo2r22Ama7cyiXnl+gWkfw/Mzo6IAPcfRJCgrmliEKYny6rLyEQ1Ia2kb
         1xSFpdoX8zNQqeS4iu3E9e+etkFx/L32a5oNW62L1l8J4z4DJcnWAKEts7G3kTg6K2QP
         8DxphOB/wPwDyPmFOyBeLm1sB9otw3h/XNOdiIHRzxGFe0+9N3IlGstdqcquaPHj+Lja
         QiWhWz/9AiQWj7iq+gcHe4yPy3mI64KHaxwscMomo0ZaKyxpwbvH4R4T+HnxcsevKnhz
         3n8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827810; x=1799432610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
        b=N9ofQhb9t1q1V9vgGOod8tn3PDsXcUv6iMW+TiqdA7P9eW/Qfs7OdGOZbpRaocFsab
         AJym5gKHQ7xvWEuyQBt94SNEG0MkvDucxo8D0Fmwro5Lytcjf6qN1nkip1h4yCMDKrqr
         Fpipk+WHasbbmTJL9WsIuU8hJ51kElXkpUPal6Hc7lD8/ol8PKrMkwFLbM798AzAAh1h
         Y9ozUNtWY4AX2whQb0lLwayBdC82DfApsWDMaxDOLhjIfvp9y6+SUAzRrYF+x5mYQYPC
         3WwVACqw8kpFUTPv+8ywtsIJfMapIBjDLBxf62wtgaYCPZHoSiQRTC59onILZnXbfpgW
         yPDw==
X-Forwarded-Encrypted: i=1; AL+hErGpHOBLWsy/g6dJHsLguHYKjEHmcPdWI0oz5d6AQ20ycNrie6Vrt1A6VpIPYm061WW5Jy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvgcgqQJlZuTGhMWKQ8LJjJ+Oz5VY+xnn3jtGge3nCS0Bbv+qX
	31MYwaUDASAdAUoovfBeVmDL8zlsVrS0jT28D9rvCwEx82OYFzJ19eJJ
X-Gm-Gg: AZFdTZfLx1NX2e8RiPWmE4leOh+MJiGvahSwonaLh52JfuLCThF7C92LwbPKm1T1eiS
	0rq10hVGq6m+ComCxbIOE64D3fS2CtkyUd5JMjfNLN7UilWsDKfLPMOzRWhNZLCPM/QInNCAQcq
	o6w1pIcqoO2NOI9TPCWQjNhpl5MG77Q4nIHNTUyAist3JWF5beBRqA0/+w2lU0l/kkmXd/IuDiW
	H6ShbM82TuTT0sCzZpBbMmaKkL2cX5V2hJOwjANqjYI/zd3nDwDkNs+twq2IkVTST6ojiyTdDLq
	mGAFSqDGi2PN0b4imFQ09emIx0h6mVTT4MYvDGGtNeDdc7ehMuCQ0Woe8tNWRWSZlXeKJw2Ty/o
	vEmvYjAfT73cpS1xRE55VHvnlEMMVSqXzBmEgL/bh7aCyJe7RNGGKMpv+CRm1DG/EizgM7fXeSL
	1keFBtmcJL/yl6XPkYvmdQS0JaMpwJoycREleFWk9T4+aX+2Zp6AG02Idt98pUgBlHdrAWTdYPz
	qdoav3J+Hpt6Zvn6y1DDnv9HHc9outYyUl4rt70QGaEyBYPp7GZ0Qja1SBfeN37X5pGVh4zBpEY
	5O3IuTXr+YspDKJzPqebJU71/Vzzht0lOONc5w7XP4vYTa5MBFnQXMzgeUKRqCHND/VzyofcNac
	M0R33DWHZGG1TsbxBIH+9/r1CCN9QB6tJ+XRy+KV+kFYPUmKodsZ1Gd5AT0Cvt2KlQn+GD1SL5S
	487CwRDGOJBeD4aRzqwsN/10h1TU2LIKjpXTHO5EgSJxWB6TamPBEbqdJcjTQf0Ak0AOzLT3a+b
	PLevvnhGdTb9E9wieBarlVvd0wE6zmzaC1ulv4+tyM=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr49479862eec.30.1798827809647;
        Fri, 01 Jan 2027 10:23:29 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:29 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] lkdtm: Add tests for corrupted hlists
Date: Fri,  1 Jan 2027 10:22:45 -0800
Message-ID: <20270101182245.1976-4-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
In-Reply-To: <20270101182245.1976-1-sactransport2000@gmail.com>
References: <20270101182245.1976-1-sactransport2000@gmail.com>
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

Add CORRUPT_HLIST_ADD and CORRUPT_HLIST_DEL, which do for hlists what
CORRUPT_LIST_ADD and CORRUPT_LIST_DEL do for struct list_head.

Signed-off-by: Ievgen Bondarenko <hi@ibondarenko.com>
---
 drivers/misc/lkdtm/bugs.c               | 56 +++++++++++++++++++++++++
 tools/testing/selftests/lkdtm/tests.txt |  2 +
 2 files changed, 58 insertions(+)

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef8..fd257c6c1 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -650,6 +650,60 @@ static void lkdtm_CORRUPT_LIST_DEL(void)
 	}
 }
 
+static void lkdtm_CORRUPT_HLIST_ADD(void)
+{
+	HLIST_HEAD(test_head);
+	struct hlist_node good, bad;
+	void *target[2] = { };
+	void *redirection = &target;
+
+	pr_info("attempting good hlist addition\n");
+	hlist_add_head(&good, &test_head);
+
+	pr_info("attempting corrupted hlist addition\n");
+	/*
+	 * hlist_add_head() writes the address of bad.next to
+	 * test_head.first->pprev, here target[1].
+	 */
+	test_head.first = redirection;
+	hlist_add_head(&bad, &test_head);
+
+	if (target[0] == NULL && target[1] == NULL)
+		pr_err("Overwrite did not happen, but no BUG?!\n");
+	else {
+		pr_err("hlist_add_head() corruption not detected!\n");
+		pr_expected_config(CONFIG_LIST_HARDENED);
+	}
+}
+
+static void lkdtm_CORRUPT_HLIST_DEL(void)
+{
+	HLIST_HEAD(test_head);
+	struct hlist_node first, second;
+	void *target[2] = { };
+	void *redirection = &target;
+
+	hlist_add_head(&second, &test_head);
+	hlist_add_head(&first, &test_head);
+
+	pr_info("attempting good hlist removal\n");
+	hlist_del(&first);
+
+	pr_info("attempting corrupted hlist removal\n");
+	hlist_add_head(&first, &test_head);
+
+	/* hlist_del() writes the address of "second" to *first.pprev. */
+	first.pprev = redirection;
+	hlist_del(&first);
+
+	if (target[0] == NULL && target[1] == NULL)
+		pr_err("Overwrite did not happen, but no BUG?!\n");
+	else {
+		pr_err("hlist_del() corruption not detected!\n");
+		pr_expected_config(CONFIG_LIST_HARDENED);
+	}
+}
+
 /* Test that VMAP_STACK is actually allocating with a leading guard page */
 static void lkdtm_STACK_GUARD_PAGE_LEADING(void)
 {
@@ -904,6 +958,8 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(PTR_BOUNDS),
 	CRASHTYPE(CORRUPT_LIST_ADD),
 	CRASHTYPE(CORRUPT_LIST_DEL),
+	CRASHTYPE(CORRUPT_HLIST_ADD),
+	CRASHTYPE(CORRUPT_HLIST_DEL),
 	CRASHTYPE(STACK_GUARD_PAGE_LEADING),
 	CRASHTYPE(STACK_GUARD_PAGE_TRAILING),
 	CRASHTYPE(UNSET_SMEP),
diff --git a/tools/testing/selftests/lkdtm/tests.txt b/tools/testing/selftests/lkdtm/tests.txt
index bec57a029..f86eb4346 100644
--- a/tools/testing/selftests/lkdtm/tests.txt
+++ b/tools/testing/selftests/lkdtm/tests.txt
@@ -15,6 +15,8 @@ FAM_BOUNDS call trace:|UBSAN: array-index-out-of-bounds
 PTR_BOUNDS call trace:|UBSAN: array-index-out-of-bounds
 CORRUPT_LIST_ADD list_add corruption
 CORRUPT_LIST_DEL list_del corruption
+CORRUPT_HLIST_ADD hlist_add corruption
+CORRUPT_HLIST_DEL hlist_del corruption
 STACK_GUARD_PAGE_LEADING
 STACK_GUARD_PAGE_TRAILING
 REPORT_STACK_CANARY repeat:2 ok: stack canaries differ
-- 
2.43.0

