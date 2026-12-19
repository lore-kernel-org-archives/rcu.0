Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695338;
	b=iif0Rq1GqIPFl0pkLhDtwoNQJKDRkoPqy+fk54a036SCM+Wf1iP8ltwFytfcKsqxt2jz
	 zsKrePsEyVNHs9yQXqiYpoUr4LVBwFJr4iw5LfeH00jgwDG1p5iYiGjuOp97x5vHC4SYU
	 nt5wixCho+trYRGJku9tVUHqz65l4yvZ6U6kKsoAbVxU4kPT7JF+It2xzavwo4msDIOLm
	 rOLjj5iKHS3/CGP1P3v7Q8yx2IBthQo86dkxtfM9LlF70pBDnf/s5CQMnp6ahAqRWkpFJ
	 GMFtAGxHRXvXRBkPH9DzN+23ZuryaQ3xSBEFq2uxvEZrzlbOlN7dMgd4i404AyZit7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lPgzqKANbEPz76inc3Wzz97uNP33bY+Mm7C6301GAFw=;
	b=ot5MqA21QWdsIu4dERes59n+kGNDV0mZyHywt057g3iKayZlsMJfDxW84TaocMqR1ZLE
	 G1UBWNbjM5I8/pyW5t1zvOWZ/wlh9Q6ZnFdyr1++QMfxVLXQC5XBmUI1EvFmlVG7G9OXs
	 Rk8EIpsH6xoEhUTIPn097piUbJNylMDGLyP0QM0z2+ho62x3TF9loiWMvCWp/2NnHlGw2
	 udHfouYZaQdr6Lr2goYXIftRJweC47amWvTFb0xJ82ogAS58XbnBuDa8yWbLh56EvZAZl
	 W8aUtIZYe4wAxVm+OwMAV0w4pEIinmKJBfh/VWTg1DryK4KdjQX4zSlaiHcHwxxGA8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAkCl+kY;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E8C606A33E
	for <rcu@vger.kernel.org>; Sat, 19 Dec 2026 15:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E8C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAkCl+kY
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so10936095e9.1
        for <rcu@vger.kernel.org>; Sat, 19 Dec 2026 07:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695337; x=1798300137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPgzqKANbEPz76inc3Wzz97uNP33bY+Mm7C6301GAFw=;
        b=qAkCl+kYME3XP9NPdzvX7/EegxvsmVOxzJceorl2Bx4W9QA5EIBoABkHjGGLMb15zD
         CUM4gB1xzreXdweC3uMaO/aTcL/7UoIap4U1DDQ1L1SoM1vzQCtVulM/lrcUOtrLpS+z
         Z2qGQ2IxqxY/eaz4ptzesdV5w7PZWyJIYznjyD8Ewzk7PA4YdosAQXOgSQXG8X0cOdgo
         UKXyVOFLVeXjyP+2vvBq1ioAPNl+z608iOB07cImNhbUjXU9O6ybF1Zhpn2WmUwWeXdr
         B6kMWB2gpvHptLUHbAmqNrCKAvGrSMm/KhwmdbQJ6KI5gS9Fr5Z34C8jewFuaPLDofGV
         5EzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695337; x=1798300137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lPgzqKANbEPz76inc3Wzz97uNP33bY+Mm7C6301GAFw=;
        b=zNEOgxzbfdQa+FLWY0EwrWvZuAllBo0sz4eT3yrQVkSPOo6KawtUNiQglrl8Nh/RWM
         d5XZF6NAMP+o0yeVgd9Kt3EzYm/YlCIRggcyuJ3DN2useak3bcF9dOadmXjUiJOcrwo4
         7uwjOFLXStxi+CQqACAk9N7kmeWSPO6GfOV76DUVLSnpOpwqVqZsQsus0PamowjCd7ys
         sNZcl4xbUg+dYC5AVlp1pfjue2ZuGKiEZDgPDo3He7GGgG6jRnmI7nBoQ8j3kPi09KEA
         9mw2X5GL6tEQ1sm+SuBDq2rm/DcAEoUIu3x50OxbOJ2fjlYibeOdNfxzXyl/NueOoRvw
         riBg==
X-Gm-Message-State: AB4q+uE1zeLTm4c1CJSL42p23yc/ojPux07GjCWKJ7ejClBVPMv7bmHt
	3/6vYkGQXq74fAfuG14k2QFWfebgb7QNL2Lw3YoerMb/8E2ACNSAIAZFFCqQ0deLnQY=
X-Gm-Gg: AZFdTZfT4yTe7jePwsKNazzORookJlXsC5GACaN913KHMKVenyUsloqO/dvjc4gWuAL
	krZcnoypHCC867NUO7EbH4dpEB1yKq3yFDE4nQrTteaog5KbYc58k4TnKuLIqBrWOpdlihAIb7X
	+WYgP2XucX5cKBGK2++kF+e0hloqeISSLeGk+IrZGESru6cW1gq4XAmJ6iy3ORWsmYufgy3ybGN
	53EqtITwYXBWbE2eLyHORX295bu9YNIU2VjMAyI2xWuqKBuKkhXt97TaJ8Na//9HqtGPcFr7MG5
	ons5Pc55jGlFxFQWO+hDwRjcbAa6n7nHel0cu0tQWr6fHoiMUcFzrtAcppHJ6nqy/LWaWVRZHac
	zl7HvgolMF1BjoDeDXo4egcNb/LEwTlisHy3eShJ3I0ee2Z/uRLXML4VwfWh1vZtr4CjEbA5kJE
	t+9mzNr5BZdlfU2VgDekSPX2P21KXyxFbfqahNyQ7jf25iYAeZ30jJ6m6D+uHg8LeJjGoAJ3mgf
	m76n+6nbMSbGVc53oWXlNYcQV6zRN5jmSB4DyT1Tniu69ynQ9og3n0zDljaFuEKvr/nN620bSlo
	ZiBjw7BDfgGAoMpAPH6tyrhJGVRXuK60vVDK/XPTO0vQaG/eNIJVg+YTmAFLhTQinSCwz8kkcpe
	JaIh0Iov89BBdfz6NbyLVvt2WwV5TkgyLYR9VoFa9r/+Atyarn35dIJdSk6JSWM9p3omC9688Gk
	xeDP3bRgeTueLjPyQzqpKoNLRbwJ6czPziKm9Qiu7ySJo=
X-Received: by 2002:a05:600c:8b56:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bdb257a843mr36016015e9.10.1797695336678;
        Sat, 19 Dec 2026 07:48:56 -0800 (PST)
Received: from sanxchep-msi ([194.126.177.73])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm37392315e9.2.2026.12.19.07.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:48:56 -0800 (PST)
From: Sanxchep Sharma <sanxchep@gmail.com>
To: rcu@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>
Subject: [PATCH 2/2] rcu: Report unpaired rcu_read_unlock() at its call site
Date: Sat, 19 Dec 2026 16:48:42 +0100
Message-ID: <20261219154842.2154282-3-sanxchep@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219154842.2154282-1-sanxchep@gmail.com>
References: <20261219154842.2154282-1-sanxchep@gmail.com>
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

An unpaired rcu_read_unlock() drives ->rcu_read_lock_nesting negative.
__rcu_read_unlock() already checks for this, but only under
CONFIG_PROVE_LOCKING, which distribution kernels disable.  Without it
nothing notices until a later scheduling-clock interrupt or
expedited-grace-period IPI happens to sample the counter.  By then the
offending call site is long gone: the warnings show only the
interrupted task and whatever it is doing at that time.  On the machine
described in the previous commit, the warning interrupted
systemd-logind in user space inside malloc(), and the unbalanced caller
cannot be identified.  The report fixed by commit ee40d543e97d
("mm/pagewalk: fix bootstopping regression from extra pte_unmap()") had
to be bisected for the same reason.

The negative count also stays in place.  Each later
rcu_read_lock()/rcu_read_unlock() pair in that task then runs at depth
0 or below, so those readers are invisible to RCU, and grace periods
can end while they still hold references.

Check the sign of the new count in __rcu_read_unlock() in all
configurations.  The fast path already tests the result for zero, so
this costs one conditional branch (a single "js" on x86-64).  When the
count is negative, a __cold helper warns once with the task's name and
PID, which gives a backtrace through the unbalanced caller.  The helper
then resets the count to zero, and the normal outermost-unlock
processing continues.

If the extra unlock happens inside another reader (1 -> 0), the
underflow is reported at that reader's own rcu_read_unlock(), so the
backtrace names the enclosing reader, and the culprit is something it
called.  This is still far more than is available today.

The PROVE_LOCKING block keeps only its upper-bound check, because the
lower bound is now always checked.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Sanxchep Sharma <sanxchep@gmail.com>
---
 kernel/rcu/tree_plugin.h | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
index a6dc78018..6cda14586 100644
--- a/kernel/rcu/tree_plugin.h
+++ b/kernel/rcu/tree_plugin.h
@@ -418,6 +418,25 @@ void __rcu_read_lock(void)
 }
 EXPORT_SYMBOL_GPL(__rcu_read_lock);
 
+/*
+ * An rcu_read_unlock() without a matching rcu_read_lock() has driven
+ * ->rcu_read_lock_nesting negative.  Unless CONFIG_PROVE_LOCKING is set,
+ * nothing else notices this until a later scheduling-clock interrupt or
+ * expedited-grace-period IPI happens to sample the counter, by which time
+ * the offending call site is long gone.  Complain here instead, so that
+ * the backtrace names the unbalanced caller (or, if the extra unlock was
+ * nested inside another reader, the outermost reader that contains it),
+ * and clamp the count to zero: the task cannot be in a reader any more,
+ * and a negative count would otherwise block expedited grace periods.
+ */
+static int __cold rcu_read_unlock_underflow(struct task_struct *t, int rrln)
+{
+	WARN_ONCE(1, "rcu: unbalanced rcu_read_unlock() by %s/%d, nesting %d, resetting to 0\n",
+		  t->comm, t->pid, rrln);
+	rcu_preempt_depth_set(0);
+	return 0;
+}
+
 /*
  * Preemptible RCU implementation for rcu_read_unlock().
  * Decrement ->rcu_read_lock_nesting.  If the result is zero (outermost
@@ -428,18 +447,19 @@ EXPORT_SYMBOL_GPL(__rcu_read_lock);
 void __rcu_read_unlock(void)
 {
 	struct task_struct *t = current;
+	int rrln;
 
 	barrier();  // critical section before exit code.
-	if (rcu_preempt_read_exit() == 0) {
+	rrln = rcu_preempt_read_exit();
+	if (unlikely(rrln < 0))
+		rrln = rcu_read_unlock_underflow(t, rrln);
+	if (rrln == 0) {
 		barrier();  // critical-section exit before .s check.
 		if (unlikely(READ_ONCE(t->rcu_read_unlock_special.s)))
 			rcu_read_unlock_special(t);
 	}
-	if (IS_ENABLED(CONFIG_PROVE_LOCKING)) {
-		int rrln = rcu_preempt_depth();
-
-		WARN_ON_ONCE(rrln < 0 || rrln > RCU_NEST_PMAX);
-	}
+	if (IS_ENABLED(CONFIG_PROVE_LOCKING))
+		WARN_ON_ONCE(rcu_preempt_depth() > RCU_NEST_PMAX);
 }
 EXPORT_SYMBOL_GPL(__rcu_read_unlock);
 
-- 
2.53.0

