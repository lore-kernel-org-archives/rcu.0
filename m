Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350913;
	b=0kFaoHnFubV3WA8fkbcxnFl+gu8aFElR2xT4uj7l+yEylbXmNk4cqtr3Seo5PjaMGYCB
	 n9w885S7O0mSkd5eGcIFNWX+FeaafdB2wdpkiZFi+hYIG/znhIYPpckYIjmeVW3XeKQFv
	 1RTE+xKmvJ1gNpY/Y3srtKGaorIR8k7Ch3+W/+OzPp3MeuA074Z3VbCqw1D+p06BR0oi3
	 ppK+p5tvsK+J+OEB0lJcOpEQrWxPM92via2f4gxzw8nwHIzStP5Wx2mdCSS7TudUpxBaj
	 8zyXyq5jzRQYA9GKOkWPv0lRml2d3X9indP5ee3QRI4wfPfh1sVg/x0I/IeMIS23mkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350913;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kM/we4zqBgys+2liW9AQ7S8SgD2EGizUjA+DvokAjVA=;
	b=G3nCdUNWzOhZ4pJAq/G+8Dk02OBfDhevpPCTPwObTz0Sw8INwciARPzqfjbogz6V244i
	 id7Z2wl/DsBSVPOJ3MyIJ1q+uhiItQcB1j7L6endNVk9yAGveHsaoiEwTsZfgyEFjgvVi
	 CIcrQ8TseMVgZiBlkNI6AQo5+12wV8bWxhX0Zs/300AqnHjF6lLUc9UPdrVJeNru2kzbH
	 AzIy1H/nyGB9lhYywVsgYkJ1u7V6JIkcDiGMpnV3LEtazsO692+7vg+Bw5ssaplf7ZPmJ
	 5tXjb+iSZ2b9d/0ITdfTub9O2kIzWbKgVnbVgykkevECgKlY2b3G5/hhB3VJVH7Cx9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="IW/NdFJQ";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11BC606A322
	for <rcu@vger.kernel.org>; Fri,  4 Dec 2026 02:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IW/NdFJQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kM
	/we4zqBgys+2liW9AQ7S8SgD2EGizUjA+DvokAjVA=; b=IW/NdFJQe8czTVcB37
	HmzKlEG3pWc+nMdJ0MoZCr9gr+ZdTQpz6wLj52lGGWtK/iUJ4kLjFpdaGg4ww0jl
	BTtQCb63VYH2pLgmAL9+GEsEasVLH8qGdUjPnxq42gBua3ddhGwqOIWcGr2BNsUx
	miBr+7ejp73uPeTilb1+jyaxI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnd65uIxJrO0P_Jg--.40471S2;
	Fri, 04 Dec 2026 10:20:31 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: "Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	rcu@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] rcu: use IS_ENABLED(CONFIG_RCU_TORTURE_TEST) for rcu_is_task_rcu_boosted()
Date: Fri,  4 Dec 2026 10:20:28 +0800
Message-ID: <179635082789.74470.3581293285870104757@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:QCgvCgDnd65uIxJrO0P_Jg--.40471S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw18Zr48GryfArWfur48WFg_yoW8Kw1kpr
	WrAFyrKrn7Ja4xCa92vrn7ur9xCwn5X347KFn8Ww48Wws0vr1kG3ZxKF4DtryaqF18KF4S
	vFyYqrnIyw1UAwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Q9DDGsSI28loQAA3c

Modular rcutorture can query whether a task has been boosted, but the
declaration and implementation of the real query currently require the
built-in form of the test symbol. The test then sees a constant false
result.

Enable the declaration and exported implementation for a modular test as
well. Leave the RCU_BOOST-disabled stub unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 50df5afa6d41 ("rcutorture: Check for immediate deboosting at reader end")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built kernel/rcu/tree.o on x86-64 with GCC and W=1. With RCU_BOOST=y and
RCU_TORTURE_TEST=m the rcu_is_task_rcu_boosted symbol was absent before
the change and present afterwards. No rcutorture workload was run.

 kernel/rcu/rcu.h         | 2 +-
 kernel/rcu/tree_plugin.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
index d60444bf3a02ddc48d50aa975ff495fe0b42383e..b3bcef7eab75d68f7daf97d413fd78013ebc44f4 100644
--- a/kernel/rcu/rcu.h
+++ b/kernel/rcu/rcu.h
@@ -718,7 +718,7 @@ static inline int rcu_stall_notifier_call_chain(unsigned long val, void *v) { re
 void synchronize_rcu_trivial_preempt(void);
 #endif // #ifdef CONFIG_TRIVIAL_PREEMPT_RCU
 
-#if defined(CONFIG_RCU_TORTURE_TEST) && defined(CONFIG_RCU_BOOST)
+#if IS_ENABLED(CONFIG_RCU_TORTURE_TEST) && defined(CONFIG_RCU_BOOST)
 bool rcu_is_task_rcu_boosted(void);
 #else // #if defined(CONFIG_RCU_TORTURE_TEST) && defined(CONFIG_RCU_BOOST)
 static inline bool rcu_is_task_rcu_boosted(void) { return false; }
diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
index ae5d21bae7bc0f4ee71fe29e0455567eeae78f54..cb49520ac3ecf9186a9ff0d865e0df1d7e3d6276 100644
--- a/kernel/rcu/tree_plugin.h
+++ b/kernel/rcu/tree_plugin.h
@@ -1344,7 +1344,7 @@ static void rcu_spawn_one_boost_kthread(struct rcu_node *rnp)
 	wake_up_process(t); /* get to TASK_INTERRUPTIBLE quickly. */
 }
 
-#ifdef CONFIG_RCU_TORTURE_TEST
+#if IS_ENABLED(CONFIG_RCU_TORTURE_TEST)
 
 /*
  * Is the current task RCU priority boosted?  This is used by

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

