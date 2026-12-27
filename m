Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403559;
	b=CvlvTx7SE0Vp/VIFIM3OMC+JFbbhii24le0daCDb0VmgaOckXUt1Of0fKBfosweKGPxb
	 xoPeS5s6Zj0BncRtFqNLb5JiqVfCFu79PJ8VIYqFmbcINCgMp7zmXcqRuP56iVVMvPEbq
	 z9CF9j2n6Bo1Q8V8e7aYcoiRYW3GiwaWkF93SMVkM2RawYHnX+ZMsM5AP61O3CcoS21t5
	 8RgMJxa0naz1dLmZuozBIQeATsMrhcWHs2+6NtbHJcSXRucicSeNL7Kc9gl98760MgcyC
	 jQEmGgPneF85+AsyQb0XJB23Ilt+rGBmGl/xNNA4heIU929PS61R89KMXlBi/O/assQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u+NLC9HQg5bYv0dI77tdUEDNd1dp2l361wpAp01tCt4=;
	b=a7AmX1zrNTETf2PzdXBRLO9mGwtpgMKS27uR3ERclGpTbOhHMms/QlqB2I3iZR8nZRi0
	 yIDRUYrTS4JCLY5RwU+egQOUdf1s9uJWG40jXN2Z9+OtM0wklhbbDgrHjIImuWkeApUvB
	 yQzWfWLkb9WR5UqHXWfbFv4Zg1iIztDzOVa+7rmYud/ycVKQx4pLOqkkQyesDTuED8AXe
	 GAf3HOKgXjnPyVwwEbrkiH6O/14xKuDDLGTzxChaSna6p42Y7B8NSgwSObp344+jecVkC
	 VGOhNRoT3FcZL/834ikWUtbYBM3Nu8DWk03IHtwmbMHpOfKLqWUXr73aRPosj3UYIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lvtN3Onl;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A591D606A321;
	Sun, 27 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A591D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lvtN3Onl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403550;
	bh=u+NLC9HQg5bYv0dI77tdUEDNd1dp2l361wpAp01tCt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lvtN3Onl0BXYMgYU3p4RHsnqghkenlp1nSOi65UNIqMVM+9SjliNDIMzoZr6sMEUl
	 X4j40H5gNuhYF5rDnsSpZ4Q5KvABz3TCw+MXPnrayNcw3yXA3oUHScpqKI43cXc+Si
	 AGDsLcAsvMVzPYi6FT9oTEbIPyIjl4Fi1f7VTVioMm3rchzqRE0sEm+0zbJSgelMOa
	 3HhitTAHmg/1NkYCmLVqoYOnR+JpT4/psVjwBfOUoTVPxmfFWXUCvvwGhCJhDyMu0y
	 e+jn8Zrbkly+f272wdd9wvwfhog1eCeLwI22YofJEs/Dq883DBUU4KvgA7OAcq3n7m
	 Q8j7TkAVqofdw==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3f4NMFzkb2;
	Sun, 27 Dec 2026 15:32:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	lkmm@lists.linux.dev,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH 2/4] tools/memory-model: Add smp_wmb__before_release()
Date: Sun, 27 Dec 2026 15:32:24 -0500
Message-ID: <cab095f6499e95eb5ad506c7bb5a36424698242f.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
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

Model smp_wmb__before_release(). It orders the earlier stores before the
stores which come after the next store-release.

It is weaker than smp_wmb(), because it is empty on most architectures.
There, only the store-release gives the order. So the model guarantees no
order without a store-release. A store between the barrier and the
store-release is not ordered before the later stores.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # v3.15+
---
 tools/memory-model/Documentation/explanation.txt         | 6 ++++++
 tools/memory-model/Documentation/herd-representation.txt | 1 +
 tools/memory-model/linux-kernel.bell                     | 1 +
 tools/memory-model/linux-kernel.cat                      | 3 ++-
 tools/memory-model/linux-kernel.def                      | 1 +
 5 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/memory-model/Documentation/explanation.txt b/tools/memory-model/Documentation/explanation.txt
index 34aa3172071bd..df7cb113cbdb8 100644
--- a/tools/memory-model/Documentation/explanation.txt
+++ b/tools/memory-model/Documentation/explanation.txt
@@ -2765,6 +2765,12 @@ they behave as follows:
 	events and the events preceding them against all po-later
 	events.
 
+The LKMM also uses a special fence event for smp_wmb__before_release().
+This fence is meant to be used just before a store-release.  Together,
+they order all po-earlier stores against the store-release and the stores
+following the store-release.  The LKMM guarantees no order for this fence
+without a store-release.
+
 Interestingly, RCU and locking each introduce the possibility of
 deadlock.  When faced with code sequences such as:
 
diff --git a/tools/memory-model/Documentation/herd-representation.txt b/tools/memory-model/Documentation/herd-representation.txt
index 4e19b4f2a476e..95ad4b6ea7301 100644
--- a/tools/memory-model/Documentation/herd-representation.txt
+++ b/tools/memory-model/Documentation/herd-representation.txt
@@ -44,6 +44,7 @@
     |                         smp_mb | F[MB]                                     |
     |                        smp_rmb | F[rmb]                                    |
     |                        smp_wmb | F[wmb]                                    |
+    |        smp_wmb__before_release | F[wmb-before-release]                     |
     |          smp_mb__before_atomic | F[before-atomic]                          |
     |           smp_mb__after_atomic | F[after-atomic]                           |
     |                    spin_unlock | UL                                        |
diff --git a/tools/memory-model/linux-kernel.bell b/tools/memory-model/linux-kernel.bell
index fe65998002b99..2ca9a647c3452 100644
--- a/tools/memory-model/linux-kernel.bell
+++ b/tools/memory-model/linux-kernel.bell
@@ -29,6 +29,7 @@ enum Barriers = 'wmb (*smp_wmb*) ||
 		'rcu-lock (*rcu_read_lock*)  ||
 		'rcu-unlock (*rcu_read_unlock*) ||
 		'sync-rcu (*synchronize_rcu*) ||
+		'wmb-before-release (*smp_wmb__before_release*) ||
 		'before-atomic (*smp_mb__before_atomic*) ||
 		'after-atomic (*smp_mb__after_atomic*) ||
 		'after-spinlock (*smp_mb__after_spinlock*) ||
diff --git a/tools/memory-model/linux-kernel.cat b/tools/memory-model/linux-kernel.cat
index d7e7bf13c831b..8af297d8da14d 100644
--- a/tools/memory-model/linux-kernel.cat
+++ b/tools/memory-model/linux-kernel.cat
@@ -32,7 +32,8 @@ let po-unlock-lock-po = po ; [UL] ; (po|rf) ; [LKR] ; po
 (* Fences *)
 let R4rmb = R \ Noreturn	(* Reads for which rmb works *)
 let rmb = [R4rmb] ; fencerel(Rmb) ; [R4rmb]
-let wmb = [W] ; fencerel(Wmb) ; [W]
+let wmb = [W] ; fencerel(Wmb) ; [W] |
+	([W] ; po ; [Wmb-before-release] ; po ; [Release] ; po? ; [W])
 let mb = ([M] ; fencerel(Mb) ; [M]) |
 	(*
 	 * full-barrier RMWs (successful cmpxchg(), xchg(), etc.) act as
diff --git a/tools/memory-model/linux-kernel.def b/tools/memory-model/linux-kernel.def
index 49e402782e49c..bf90d36e38886 100644
--- a/tools/memory-model/linux-kernel.def
+++ b/tools/memory-model/linux-kernel.def
@@ -20,6 +20,7 @@ smp_store_mb(X,V) { __store{ONCE}(X,V); __fence{MB}; }
 smp_mb() { __fence{MB}; }
 smp_rmb() { __fence{rmb}; }
 smp_wmb() { __fence{wmb}; }
+smp_wmb__before_release() { __fence{wmb-before-release}; }
 smp_mb__before_atomic() { __fence{before-atomic}; }
 smp_mb__after_atomic() { __fence{after-atomic}; }
 smp_mb__after_spinlock() { __fence{after-spinlock}; }
-- 
2.47.3

