Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231105;
	b=jW3GDpaVfgKb4fRtcijQtR28W419IXZypzN+2DSy/Bpj8mnj8P8K7RSCFp/zFPD8eht9
	 M4wAoJsALDBT1mFVK6CqVkecEvoBqLJpcaucXSkyRflxpTAXH16HHNgSYLqluc+I4T0Ov
	 6FIZW4yF8KwrKlk19Yxlwi9zZTXhRvp121ozLKFXcw4S55+twlpxy0PJQ3hD0qIDXySHP
	 kr6ZaqqsMRZpvRr1vMFlfRLNTH2pWVD1nMj201o8GKis3u3xEGR0k+DNP8wSsrM4YLkuY
	 m5+yaqWSuBV6AI1t8xMeN/jkFQVVDxgiqiaos1eYS5TXCw+mq1NMgdIdt/l1kG+x4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=72hck0WU1uTbxXzW64CmsPZ+iXRYRNMhmn0CXmp57YE=;
	b=bwJNyfyHxgI2YEiGhtSejLPZJiOcI8rxr818sfEZ99mfePKRPIdwzOeQ/2VzOvLiIqo4
	 ce9ftvqBP9U7wX1fX4bQxWVuv5JnxkZeFTWD9UY/A/trYxbw/vk1SK5i5H6AHKBKqQtsW
	 8vSbbU6Xc2hXW9Xc/Sr1EqMCyswA19PRzA4/ccsjypDwtIjkvDcwV3O0ncK0t0vbgtxxz
	 2cBfk2IzZBE8iVUvI49Zwinl97kXuDeE0Nll0WFAd9l0ooHI3g+xxlxPBOWa9cWd3/FtU
	 OoBu8PDe64yRORbp6y+RbRe7LcNUmNtZGHZ233OVao63UUqKqWhHub8jQAQ9LjnixRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nh9byu3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3E6AC606A31A;
	Wed,  2 Dec 2026 17:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nh9byu3t
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A9D221F00893;
	Wed,  2 Dec 2026 17:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231105;
	bh=72hck0WU1uTbxXzW64CmsPZ+iXRYRNMhmn0CXmp57YE=;
	h=From:To:Cc:Subject:Date;
	b=nh9byu3t3kuO6sto8OVu1ZIxksaecZ3T5m1wMGdDiW6xu70vG9CQJuUhg/JZ9QX7x
	 a4t6nsQh9TAIYbjLQkonvyx8CEP0R3xcTiFi+BvSsx8AO/AQaOGBg6/75ksgI++QiD
	 E4vJdpsgUrU0pwhlh6LBLiS/4cwhBF6cafLh5Fz9vpcN929Nw/ljqyPO2Rf19VlQ7Z
	 5TRvBMrFOTL5mzp156mnZu3VNgYStDAQFSRiFdMs1Tq7rWL5GflXTyNxmMDbnHTgHV
	 kLPbyx5ktxX4UY2Kcy3AGEitkPdQA6y9uthIoCrEofiI0Sifn6/YQpq7AmA/I/fVgy
	 KOQ3dpQifdbPw==
From: Joel Fernandes <jfern@kernel.org>
To: linux-kernel@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Joel Fernandes <jfern@kernel.org>,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] rcutorture: Run TREE03 priority-boost and forward-progress tests separately
Date: Wed,  2 Dec 2026 12:04:45 -0500
Message-ID: <20261202170448.2675647-1-jfern@kernel.org>
X-Mailer: git-send-email 2.54.0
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

The priority-boost test holds a reader in an RCU read-side critical section for
up to test_boost_reader_ms of CPU time, which can hold a grace period open for
seconds. This interferes with RCU's forward progress testing causing OOM
errors.

This commit therefore runs TREE03 with only priority-boost testing by setting
rcutorture.fwd_progress=0, and add TREE11, a copy of TREE03 with only
forward-progress testing, by setting rcutorture.test_boost=0.  Add TREE11 to
CFLIST so that both are run by default.  This costs one additional scenario
however it prevents modifying new and existing tests which lowers risk of test
regression.

Signed-off-by: Joel Fernandes <jfern@kernel.org>
---
 .../selftests/rcutorture/configs/rcu/CFLIST    |  1 +
 .../rcutorture/configs/rcu/TREE03.boot         |  1 +
 .../selftests/rcutorture/configs/rcu/TREE11    | 18 ++++++++++++++++++
 .../rcutorture/configs/rcu/TREE11.boot         |  9 +++++++++
 4 files changed, 29 insertions(+)
 create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE11
 create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot

diff --git a/tools/testing/selftests/rcutorture/configs/rcu/CFLIST b/tools/testing/selftests/rcutorture/configs/rcu/CFLIST
index 98b6175e5aa0..44a3d6e24d8e 100644
--- a/tools/testing/selftests/rcutorture/configs/rcu/CFLIST
+++ b/tools/testing/selftests/rcutorture/configs/rcu/CFLIST
@@ -1,6 +1,7 @@
 TREE01
 TREE02
 TREE03
+TREE11
 TREE04
 TREE05
 TREE07
diff --git a/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot b/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot
index 90318591dae2..0c2c8beba4cd 100644
--- a/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot
+++ b/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot
@@ -6,3 +6,4 @@ rcutree.kthread_prio=2
 threadirqs
 rcutree.use_softirq=0
 rcutorture.preempt_duration=10
+rcutorture.fwd_progress=0
diff --git a/tools/testing/selftests/rcutorture/configs/rcu/TREE11 b/tools/testing/selftests/rcutorture/configs/rcu/TREE11
new file mode 100644
index 000000000000..2dc31b16e506
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/configs/rcu/TREE11
@@ -0,0 +1,18 @@
+CONFIG_SMP=y
+CONFIG_NR_CPUS=16
+CONFIG_PREEMPT_NONE=n
+CONFIG_PREEMPT_VOLUNTARY=n
+CONFIG_PREEMPT=y
+#CHECK#CONFIG_PREEMPT_RCU=y
+CONFIG_HZ_PERIODIC=y
+CONFIG_NO_HZ_IDLE=n
+CONFIG_NO_HZ_FULL=n
+CONFIG_RCU_TRACE=y
+CONFIG_HOTPLUG_CPU=y
+CONFIG_RCU_FANOUT=2
+CONFIG_RCU_FANOUT_LEAF=2
+CONFIG_RCU_NOCB_CPU=n
+CONFIG_DEBUG_LOCK_ALLOC=n
+CONFIG_RCU_BOOST=y
+CONFIG_DEBUG_OBJECTS_RCU_HEAD=n
+CONFIG_RCU_EXPERT=y
diff --git a/tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot b/tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot
new file mode 100644
index 000000000000..fcb164650a22
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot
@@ -0,0 +1,9 @@
+rcutorture.onoff_interval=200 rcutorture.onoff_holdoff=30
+rcutree.gp_preinit_delay=12
+rcutree.gp_init_delay=3
+rcutree.gp_cleanup_delay=3
+rcutree.kthread_prio=2
+threadirqs
+rcutree.use_softirq=0
+rcutorture.preempt_duration=10
+rcutorture.test_boost=0
-- 
2.54.0

