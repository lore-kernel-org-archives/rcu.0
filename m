Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350952;
	b=JFaEWOpbtqQGNHV5DwXi7VpA4NvvmRxjSEgoXPeQnTMBEFa0ooCpwWxpbF9jUBxpcTCv
	 b9bd/pPB909dpvcT4rRWegGZptFGoSZk20FifpwjD3uVgIkpr+CBh7aTqmZ22E3y880h1
	 M+iUyV7IB5xkYj4yXq5/puRvYtU+Da0mEO8hzOM1wnlyIreDA3vKV77oZy1OgdhBK35IS
	 N1xq6Rhu9xRhJ44t5OKiKpDEEG1yede7oxsQ/TLryhAUHRrGhCI+CDGNBew6CxvLX+wlL
	 MscGI1PFltSRDFfmSdgVqTfXwHE5YnvupD6MtvkUfCj3l745gRwYSmMo+aTindDMV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350952;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QBt5EN+r4mXzh9e+qH59vif+j3lZg0aQbJT+IzE7qBk=;
	b=dqqiCGACUWZUxbhASBr5SsHgPb6BWlqYR8pU78/TWB+e9rLNzxVjwGAvRQDpzbdGJwIC
	 KjUbKsPAIyVG/7/iZzb2rRl9br0b+kQ/daWSzGq1+CF2k11LhfGoA/RpJXekYSy739Nej
	 HHcixNksSrSrfBUKDO07y2kKT6P7j+U9LeM8e+110BhcA9rG+YXjpgFIupLEIX8PanEJl
	 ZCr+HBOKUjsKNEnC3oCs0r4Xg9zR7ioUm4+FTgOzAwL5r/3rlKusFSWvWysS3b9Kv7b0L
	 0z+pgLsmkfGnqTXeYef01vE449ltIcfUK8osYjKeyJMIJ/dFHU58b+iU1b+FtbEvxlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DF6VlJqr;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9915606A32D;
	Fri,  4 Dec 2026 02:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9915606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DF6VlJqr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QB
	t5EN+r4mXzh9e+qH59vif+j3lZg0aQbJT+IzE7qBk=; b=DF6VlJqrFAtfZokC2w
	f2Do1yTIEo7ElTlmoegNHRbAMEnEPqf+nR3eNwgDef1HLcQAYXermpB3SLxS5dU5
	sl9ecavt5BlVWdXBk79Owt/X96lSAzvTNr9qaIgH4wAVc26YEJ9/XJgJlNSOCb1s
	c1EM6vu4zkgziwnhkpFclZt/g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXn6+0IxJrjgDWLw--.30432S2;
	Fri, 04 Dec 2026 10:21:42 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] refscale: keep automatic shutdown disabled for modular tests
Date: Fri,  4 Dec 2026 10:21:39 +0800
Message-ID: <179635089894.74470.15613341564830901965@163.com>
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
X-CM-TRANSID:_____wDXn6+0IxJrjgDWLw--.30432S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFWxuw43CFyxJFWxtrW7twb_yoW8Aw4kp3
	yrAw1Dtw1xXrW3A3WxZFs5WFyYk3Z8J343KFykK397C3Z3Zr1jgw13KF4UWa429wsagrsx
	XrZIvrnI9FyDA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi-BMNUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hZVHmsSI7Y8jAAA3v

A modular refscale test used to default to leaving the machine running.
The conversion to shutdown_secs tests CONFIG_REPRO_TEST, which does not
exist. The default is therefore 300 seconds even for a module, and the
normal completion path can power off the machine.

Use CONFIG_RCU_REF_SCALE_TEST to restore the module default of zero.
Keep the built-in default and explicit shutdown_secs overrides
unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b0c8dd5097aa ("refscale: Ditch ref_scale_shutdown in favor of torture_shutdown_init()")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built refscale.o on x86-64 with GCC 11.4 and W=1
(CONFIG_RCU_REF_SCALE_TEST=m). No runtime or hardware test was
performed.

 kernel/rcu/refscale.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/rcu/refscale.c b/kernel/rcu/refscale.c
index 4f3460700e34b159228b06a742ba6ef48940d007..0045d3367277bff7104ae5ad09e74b99511d904f 100644
--- a/kernel/rcu/refscale.c
+++ b/kernel/rcu/refscale.c
@@ -93,7 +93,7 @@ torture_param(int, nruns, 30, "Number of experiments to run.");
 // Reader delay in nanoseconds, 0 for no delay.
 torture_param(int, readdelay, 0, "Read-side delay in nanoseconds.");
 // Maximum shutdown delay in seconds, or zero for no shutdown.
-torture_param(int, shutdown_secs, !IS_MODULE(CONFIG_REPRO_TEST) * 300,
+torture_param(int, shutdown_secs, !IS_MODULE(CONFIG_RCU_REF_SCALE_TEST) * 300,
 	      "Shutdown at end of scalability tests or at specified timeout (s).");
 
 struct reader_task {

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

