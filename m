Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141926;
	b=WxpmI8wEGeyThloKFBGGiM9Cqv/8j/P4KJUcKaehaN69w5e+SoQKdY8mbUcV88oNrADB
	 cZyBairgmSZtif4bmp3at5+fdgYMGQIMcuYlLlvt2PCs86JKzkC907XctdAVv3OSwH/g1
	 QRSuH4A+mr4q1tKexkVaLS44fSmW40zACZRhCnyQOuv/eq3TYs0gAoHYtQsBQWm4u+N4l
	 AVVrE87XbOUavs17DEJ8PgIDX4ich+5B3aC351/c1HE2f8vbm1uIctPxAPwuXUGsQCAma
	 A+Q1l2ifVT3dvLtGXz+SQDP3xCHkU2Yadz5v2dkp+kuXvYzuksKqksLL+SH8SlQ8m7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
	b=wpGdZMKW/wLt95rdVYjpeJ9wW0LSInPkn8kD8pJBlc0qh/jY6x8M0wHvlJHmp2xT1OAM
	 9Qa9uF2xV18gGK9JTR9lXMIOPGNwKkH6vFR8TITj5Xwf858+v9CpF2Q2sIAFR6/aqlM3H
	 G/Jg4h8r7o4iOSYyxC+MmzIjWUOppd+KAFM32lgASgkwjiwqCZwPd5ZsYbkl30cMWEPAB
	 SQEOqbHuKeUiThSlrRMngVN1OFMrNWvCzQf/mFV3lqTjAz2cXL54zzxD5V3Np1YqQARTe
	 CnoV9EWeQ8/0UNryLsKWRuyJeAZVFk4xI0FKOiro5bg3Kh935kt59FpaDkRQcFfitnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VovyOyPC;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094E4606A327
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VovyOyPC
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso16579992eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141925; x=1796746725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
        b=VovyOyPC1vP9GvkJ9HB2EUYgTO+NhTxiJ4DZlPFTeU26Ov2gEaqFiexG0P0tqW19de
         EQlugdTIHhsYeFXrTmjQmAnfHkKaVN5GYBeqqBhtX+Gh6ad/mIhteVFKVbImFZ+EHk0J
         Ah3w0EhD95fy3QFYfFc+A5dZD8LkzvOW3PqnnZNE/WBcSgb6KxMo+1eAgcyyQt4Vh3Zy
         JUpnJRp0V6GxLxhGJwRZ/E9uF78uhoigoPsF+hMl8UNwMhye5JzUJTXkuJgUl5SBor/9
         ch+j5qZisSQIXIRUFdzubmfdY0axVAZolCujVIdr05spRozd6wELmos7jsYFzxCbUh9L
         tTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141925; x=1796746725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKhDmBNbwmS+HjBxTn4WKESXsiYQH9Ugs7ThVMETUnQ=;
        b=E44eOuZKUbTtW9cPxy1wLAYm23mp3LQofSupxfX7tYm9VEteKttfmmq08vFajllRvr
         xbG8cRE3rdGQCFGCXR8nZ1OQDpTBjbMYhsNS4NTAE4SrqbykU3AtcZr4YKywiKWCdKUn
         AFjDJrdLR3kyE1LSaRq0HeR4WPNVNxvkC5I2TbKmn2BOleEwbgL0B6EHfBDvJILrKKTg
         MFW/K0OKptVcJk7Z2O/THYu/usIrdCVHU3dGRQxiz+P7w6mjgJjDgTas5IFWIMYzDqyL
         Gc0hLINnX673bUX/gUBmgrKUmZzv/Cd47phra7BtUgniLojv09vTmkLRuCadjp7sI4ky
         0EcA==
X-Forwarded-Encrypted: i=1; AL+hErH8YaggyrojC1MRY7vixusZQNC7yMfPJEmc4j9VCKwrsuv21TnGDdsnLKyq73hzt9ygGH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NN6Be4Kc0kbeOIC9ZvdOAuMftzvhMtxTZNWbvBWOpBmHS+7mR
	p9WfFseiPaYZRZTcjW9Iu8luzyHOvG96YDUx7PiVS9tCm6L4G5PDqEIs
X-Gm-Gg: AZFdTZc9bCByyZNyLgYVj+BNbWJS14xKidY0Se+qqmDQppsbIiyuVs06ixkQy9GgdmK
	fd2ycugH1xkNzXcTdwzqH+/VOs+1v7vl0nbGP9nDuH03xi8PkiEuk4lVL3WvKrznaylBNb/5Y9x
	a4omq3VCQLNDbKUfWQcHmpKKMU1wVbgUM53o17KUJU+bXB+l6D9cqi1SetSdM5vfW2p/2KELstn
	ulfoaPYin512sVhQrk+1PfHhqlZNL42rIj7ZFmwgJCjszCnLmwdG+gPO/GrNssRCzzPqQ1dvkZG
	OHyqFdxPMtBEJgGlpUUOsZfq16FTzaJiyNnZCWR6Auz+T4nn7eUVhaF2AwHJHMbt/0f6Yh5Rlc3
	ps00Ohhs+ph/FTr0fvrp6FRBA1aXLeYjH2YHLWd/Zt7Sq/oM8vrf4VVYqCt/b4V/XojkezynUz9
	KG72STjO2mW7+4oVoYmlgbWPRyI8+CvsL0px2kvOpAKgkUL+WBvjg9A50nmKaS7ffbYgRlXlAeG
	jvOl9SrJj9xqbiKCODo5HtETjAhMk+kGiW6218+ejhAyaFliPoVOEfOu2I0XimMdwKBD+s+Vaex
	cuNBEiNIk4GmYu0imcSWnQ+733tOdt7NvVngW48yUp0haqmrCryjr3JMv/qJDdgNNknu05CXUY1
	6dDHnLO0=
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr37333796eec.22.1796141924591;
        Tue, 01 Dec 2026 08:18:44 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:44 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Wed,  2 Dec 2026 00:17:59 +0800
Message-ID: <20261201161815.1637481-2-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e..1ab5a1cdc163 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0

