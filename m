Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252079;
	b=Dm4Ywg1qu0Rmtc1Tg4Kz3E2M9JS8F8n2MPUhmTeghz4UKXJsRsC3iHcT9HxBHxyKXEKP
	 nCJ6iVsDgkvXwXCCGfnvXH1V1nJ54TFZulP4AbjgOrSr+EJLux5alKdMDOVyGF4TgjzXT
	 T/WHnx0gjyMFbd0KqFj5n3dN2noy0TNRCmnKRvF7ks+xUnjrPsIaptf2pWGIJ2NkmhYhU
	 p5SmMJz1V7yApHR9X5tkUy3I1YYrMeBZvsNcrJaVLaO4Z1FhUnVrECAyEdTY3iRdLltlD
	 4fcCcTA9k3sq+RRNVIr5S3vKe2+WTYJ143y78dIqu/ZhiBLZhUtihpVkdW3EdRW4GuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252079;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Nk95pUULtMr1pognbGPTwm4GnCKm8pRdryKnoifyul4=;
	b=yoOXKnRuEMlob1BWd2K7YBwz/ouTtCgxJ1DQ91PxIKC5QxPastwmvjaQ7AJsuVeGPtcI
	 OE89pZLI2CMMCSKdJ08gdWg4QpSEd/NaJTMkSz1xbLRxjGaX1Y0/6Lm57S4TxOOp88jbm
	 LXGg8YHA7OrfVc0mMnMnksTLmXTnKCVui/maMSzmhFnfpuNHM/KueGfpgrOh9w/Ukx6gX
	 hipPEw24U0n32XugwPsV3fXBtgCe+MvP1NeD/441lUYxC6oGGwytfM5N2LWbTUhU6FtV7
	 K8odq43P9IwmM5yIdI7dGbtdfKf65F9zDfIuOpCiylm5SuUwPFTNR/QZcxF5lQ0bwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DMD63Z85;
	arc=none smtp.remote-ip=95.215.58.51
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D44606A327
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 12:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D44606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DMD63Z85
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BgOAHfR7F4xeun2WaNbAsBuoIk2ZBR9me3d0dxufAhk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797252076; v=1; x=1797856876;
 b=DMD63Z85vlLBxH0HxzHKqjzX6g1UdrKShPCZJmAv9QUFcQ3JjL2J+B7e2ozGWF2rvSqBpe4p
 icoGfSz9VEEJ8gmM3Pg44NoGBNs9PEWc9y0XVJgTsUof2dSvYPvhHThTr37Q8kvsslVcvOPx2hp
 ZnXSbLluBKldpn6TrWqXZFoc=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d42be52f1b9cea9d;
	Mon, 14 Dec 2026 12:41:16 +0000
X-Mizu-Trace-ID: d42be52f1b9cea9d
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 07:40:44 -0500
Subject: [PATCH 2/2] fs: overlap the grace periods of the freeze levels
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-freeze-gp-v1-2-8d918c36ad7f@linux.dev>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
In-Reply-To: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

freeze_super() blocks the three sb_writers levels in turn: new writes,
then page faults, then, after syncing the filesystem, internal writers.
Each sb_wait_write() takes a percpu_rw_semaphore for writing, whose
rcu_sync_enter() waits for an RCU grace period before the semaphore can
be taken.

The three grace periods are independent but elapse back to back, so
they make up most of the time it takes to freeze an idle filesystem.

Start the grace periods of the page fault and internal levels with
rcu_sync_enter_nowait() before blocking writes, so that they elapse
while freeze_super() waits for the first level and syncs the
filesystem. Readers of those levels take their slow path from then on,
and the extra rcu_sync references are dropped once each level is held
or the freeze fails.

On a 32-vCPU VM, freezing an idle filesystem on a 1 GiB null_blk disk
one second after a small write, booting each kernel three times
alternately, median of the per-boot medians of 15 freezes, range of the
per-boot medians in parentheses:

  filesystem  before (ms)          after (ms)           change
  ext4        30.20 (29.38-30.94)  14.99 (14.86-15.70)    -50%
  xfs         31.78 (30.44-31.96)  16.00 (15.40-16.54)    -50%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 fs/super.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/super.c b/fs/super.c
index c5a0658f7aaf3..1c417bd94c5a1 100644
--- a/fs/super.c
+++ b/fs/super.c
@@ -2000,6 +2000,17 @@ static void lockdep_sb_freeze_acquire(struct super_block *sb)
 		percpu_rwsem_acquire(sb->s_writers.rw_sem + level, 0, _THIS_IP_);
 }
 
+/* Start the grace period that sb_wait_write() at @level will need */
+static void sb_prepare_write(struct super_block *sb, int level)
+{
+	rcu_sync_enter_nowait(&sb->s_writers.rw_sem[level - 1].rss);
+}
+
+static void sb_unprepare_write(struct super_block *sb, int level)
+{
+	rcu_sync_exit(&sb->s_writers.rw_sem[level - 1].rss);
+}
+
 static void sb_freeze_unlock(struct super_block *sb, int level)
 {
 	for (level--; level >= 0; level--)
@@ -2238,16 +2249,21 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
 	sb->s_writers.frozen = SB_FREEZE_WRITE;
 	/* Release s_umount to preserve sb_start_write -> s_umount ordering */
 	super_unlock_excl(sb);
+	/* Let the grace periods of all levels run concurrently */
+	sb_prepare_write(sb, SB_FREEZE_PAGEFAULT);
+	sb_prepare_write(sb, SB_FREEZE_FS);
 	sb_wait_write(sb, SB_FREEZE_WRITE);
 	__super_lock_excl(sb);
 
 	/* Now we go and block page faults... */
 	sb->s_writers.frozen = SB_FREEZE_PAGEFAULT;
 	sb_wait_write(sb, SB_FREEZE_PAGEFAULT);
+	sb_unprepare_write(sb, SB_FREEZE_PAGEFAULT);
 
 	/* All writers are done so after syncing there won't be dirty data */
 	ret = sync_filesystem(sb);
 	if (ret) {
+		sb_unprepare_write(sb, SB_FREEZE_FS);
 		sb->s_writers.frozen = SB_UNFROZEN;
 		sb_freeze_unlock(sb, SB_FREEZE_PAGEFAULT);
 		wake_up_var(&sb->s_writers.frozen);
@@ -2258,6 +2274,7 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
 	/* Now wait for internal filesystem counter */
 	sb->s_writers.frozen = SB_FREEZE_FS;
 	sb_wait_write(sb, SB_FREEZE_FS);
+	sb_unprepare_write(sb, SB_FREEZE_FS);
 
 	if (sb->s_op->freeze_fs) {
 		ret = sb->s_op->freeze_fs(sb);

-- 
2.43.0

