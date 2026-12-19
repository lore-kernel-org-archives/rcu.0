Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695337;
	b=mGTkMsmtEPZhmADFgu652ZmFV6A2Erb+Ui8ogvFateWy7XEKPUT4w+ojFyHeaKzYGPmo
	 S9QCxrXddgQ0yDTNXSMgmNXK+zAlkojd8QvTSrSQRwoLozeB5J/lcfRgbe71sdlJAfLs1
	 v7+JeubF3CxAbRZPrApjW7ujMrDUimOS4EQ0f+gpjaGx54dsiNoLwOhLGEPtEOn1IMBma
	 Cr54eryMprzN4AYeXr9qVrHAS95RgLHeffG5LMncr3XHI188yr6IeBcjy1nET7tGZVW/5
	 iY2oOdYS2+bq3vQIZ3ABVaOp4E64xKp4McPbOQPAiILV2TAbi8R1GK9fZ+uETz1sFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uspBG7sAHNAkg5yqMyYFtfILVWsCxb1HLdfpx8yRQds=;
	b=q0Edpdwxh++4DHj1i9qGsXwCs3YLI2OyBNsugIK5t15i4qbNFldDSrM8KE/vYF3q9qLR
	 uXohnFDO1EyTklX0ETlUBxmwyCmAwl5vJzcMLE+gziYlTWBxkF+eWH2KLPRRyLMW7zTHM
	 pgY0s/C1VNg813WJLM/EPAwI0D/hErGClaFATyUWDulHfh5qbzC2lBml110j9WZUcHd0z
	 FNVJudNrn5hivTx7dGmA5roT8hT0IIREtTCR31ldSD3NkXyNFclEVg1hYb1+WwrgcFUef
	 tvd+qHevW5Hb70zr4+dxgyvM5QNzNxmKqUWjvLHtnQLDlwiTKSO3xMInDUKv5uZn52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjbRhwQQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26F8606A686
	for <rcu@vger.kernel.org>; Sat, 19 Dec 2026 15:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26F8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjbRhwQQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so21975015e9.0
        for <rcu@vger.kernel.org>; Sat, 19 Dec 2026 07:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695334; x=1798300134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uspBG7sAHNAkg5yqMyYFtfILVWsCxb1HLdfpx8yRQds=;
        b=sjbRhwQQufi8doBBXPgyrk4yMC3Y95VpDkFS6VWNBs91la+ChmI3aEk6DdWWrF+0p/
         LaBBUhEPSVwfkAiGnR+cgj177jbbzUf5uH1/mKCBppQTMRC+u5mKbUwc9GfNs0o0y1o7
         mhikYxSNnpQ1IWMg2S+L3g81A5CjBiP8ezvD6lxjKiksf8eK2s13SfJHMf7bLfc8Qx+w
         dOJ+d48TsMt8lOIXt/xAkI+6+h7bxVpyvI2m7WlejWmrokQ86cVho9RAbQWRXCi6HWim
         G3WFO6KoLfIzBf3h5DQnRIpngKbKNerNnHqApl2ws596kn2ZCLuK9oEaFB1NSTP1Uz+Z
         h+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695334; x=1798300134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uspBG7sAHNAkg5yqMyYFtfILVWsCxb1HLdfpx8yRQds=;
        b=wX1o0T/HtwkpLUQy1WQSGAwSpt2wIPu46IIWBUbcpT7vK29jXjeG0Y3MDQ5UxBtdiP
         YUn2r2fk7C35rwRv3IA686oTAERvvwpPcdLMWEEnqdb89H7V7/zrh1YB6trABB3r1r5H
         jx1qXFmPAUS//ShSE12nAWALiCOgZheOlliHeRDsSfwPhlHtRFy9qGwE4FD+MGY77pVf
         DC9kKkTlZdc9myqxreZSfvL3jp0APNs6m1F7tTWp65vwVmbAKeDjf4QxSfV27xSoO8iX
         RyTh3P0ppsUPnBEn0Pz7PRaUiuvnhx6KUxq3KZdsz3DWOhvVK1z3qrtMZdPUXvFKeF3u
         ajYA==
X-Gm-Message-State: AB4q+uFEYWh6JJ3ZiO35Rpc1hHS54TpYo5TnHcpENEvHhKL3wJrhNzuN
	OBUNsTL1HRZc83rbYGJDk4Pt6CGZ3VTdQc3bSI5gDzsaHviaTF+NnHKQjLpMgpwe3FQ=
X-Gm-Gg: AZFdTZdkbiql5ydHM2AyG5qF4nZFDa/DHHKzJqdmcV7MnDR5HAYqG0/XqsaHsmc5++a
	5FCn5XwuhZO7hmoxicgd8v4jc49WST8xharASH65DgGQ73uEiLjBOSmNzAlI/GxhQ8LzLJRPzC3
	dScsqz/iw81abHaGlHcLrbLK/bzWeAXY5bz6ziLHv04C8xjJpS1fYKGsho19rMrsm9V/UySRLeD
	bzfpEDiRyZiGTZxAVbMbP8CRDvzi0GSq7qyIxILQfGXnFdwGjG18nTsV8PRD/oJNaz/UMJbt6MN
	1lGRxslnEMuOwqUk5LuuTcvgq3mDocmrXiia/BzjlTAhg5ieiLwS3k2x2tU36lW5t37rzZLlAFZ
	mPwyc3pXXzHDT3y5Y7GbPThNa3g4C1eawg5J7n+ezyVuFBl8tDuR9vcrXOU28BGtRks7+F9LO2e
	KOI2iLdrQ9NJ6rNiy809YTpISgI8LYjAp3uUOIxqLUHv8xx/GMtoGZzig3hoIn7vidz9qKKDNbs
	uh0odJcLI71orvFCWSGNnFeB5eUocUnWKDwzYpwUYa0K8RkVuIcXPxA42XJRSRnL4khioxo1k22
	XgXHsN86Iwc/we4MiqYqodVMNqO50C+Z6eI+NtBYuK2MFovvd5LmH5TYoJZc04FUOspKHHvqMYK
	dDfJRGtweQPa6s5J9ed7lifPmJZlL3tR1+fz13I1ONh4mebS9yE55txQaA1n2auNx6l6szjbcJv
	d5caVzVT5mKiBz9eA3Ur+NUI7qpsjmvjzDJCYAonf+zHM=
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr33515575e9.11.1797695334039;
        Sat, 19 Dec 2026 07:48:54 -0800 (PST)
Received: from sanxchep-msi ([194.126.177.73])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm37392315e9.2.2026.12.19.07.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:48:53 -0800 (PST)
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
Subject: [PATCH 0/2] rcu: Survive and report unpaired rcu_read_unlock()
Date: Sat, 19 Dec 2026 16:48:40 +0100
Message-ID: <20261219154842.2154282-1-sanxchep@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On Ubuntu's 7.0.0-48 kernel, RCU observed a nesting depth of -1 in
systemd-logind.  An expedited grace period then stalled for over five
hours, with runc and an overlay unmount waiting in
synchronize_rcu_expedited().  The source of the negative depth is
unknown.  Commit ee40d543e97d ("mm/pagewalk: fix bootstopping regression
from extra pte_unmap()") fixed an earlier unpaired unlock that caused a
similar expedited stall at boot.

When rcu_exp_handler() sees a negative depth, it warns and returns
without reporting a quiescent state or asking for one later.  The IPI
is not resent, so the grace period never ends, and every later
synchronize_rcu_expedited() caller waits until reboot.

Patch 1 keeps the warning and then handles a negative depth like a zero
depth, through the existing reporting path.  For this, the shared
deferred-QS check also has to accept negative values.  Paul McKenney
sketched similar handling in a different context [1].

Once a task's count is wrong, RCU cannot track that task's readers
exactly either way.  Today, a reader that starts at -1 already runs at
depth 0 and is treated as quiescent.  Patch 1 applies the same rule to
negative values, so the risk is the one that already exists at depth
zero, and the permanent hang goes away.  I would appreciate a check of
this reasoning.

Patch 2 is optional, and patch 1 does not depend on it.  It reports the
underflow at the unpaired rcu_read_unlock() itself, with a stack trace,
and resets the count to zero, so that the task's later readers are
tracked correctly again.  This costs one conditional branch in the
unlock fast path.  If you would rather keep the fast path as it is, I
can rework it as a debug option.

In QEMU/KVM tests that inject one unpaired rcu_read_unlock() into
unpatched rcu/dev (0c7ec26b4d8e), the unmount was still blocked 70
seconds after the affected task exited.  With patch 1 alone, and with
both patches, it completed in every tested case: the task in user
mode, in preemptible kernel code, and with preemption disabled.
TREE01, TREE03 and TREE09 each passed a 10-minute rcutorture run with
both patches applied.

I used OpenCode with claude-opus-5-5 to help analyse the incident
logs and kernel source, write the test module and QEMU test harness,
draft the patches and changelogs, and run the tests described above.

[1] https://lore.kernel.org/all/b1b5d560-7c9b-4098-bb0f-469dcea4d8d6@paulmck-laptop/

Sanxchep Sharma (2):
  rcu: Don't stall expedited grace periods on negative nesting depth
  rcu: Report unpaired rcu_read_unlock() at its call site

 kernel/rcu/tree_exp.h    | 20 ++++++++++++++++++--
 kernel/rcu/tree_plugin.h | 34 +++++++++++++++++++++++++++-------
 2 files changed, 45 insertions(+), 9 deletions(-)


base-commit: 0c7ec26b4d8e01466da76f676c414845e3792035
-- 
2.53.0

