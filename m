Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557458;
	b=jQD0WDc4wS4bsqEX8+kJzujBvWFGIqk0GVjjXRu8XZMVw2fnaJ33Dqm0JBnuuRGSGiRY
	 f2pSk5trunrmSDhdjH1CSiUFxO0R5Upj8iWVuJh5kLk3M5kRB+Y5I5K28rrTKTBPkK2HJ
	 y2hlq74y41PddUbH8z4CdMgEZuXiPaQsGJSdTCQVpWInD4ZPqYS9I8CuQt+BASXQ/2hsM
	 QgUxu33k2gPPNXAseQSJNcWTKDBHPoNKDBjR4FJrnepnGCdEa3pfr9HkwKYGhGf7fTMwk
	 eIRNUJbWSOv5q0Ds3c1STC8rm/3wtsyDO9vAvzNUHon2nQ8Fks4/m4LrdGsDh8jyxHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557458;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ebC0kgT8itycNeZdNxfDfat6UY8JQGn1AsjWLUSHpDE=;
	b=e0351ogj6GPZtiWNVQoDWUHAGMUFMblpTuws2J9TsR3+MsQ3139iYtSd7nM+JnWcWIpw
	 McfdUQXvqydqQtk3aH1NmsDH8M8YxdFQBIrmN9UWaeqFdZ58dveRjwVwO1tPj/mF71IvC
	 I5NlzxEAY9CQozUT57daWHaT061sh6C0yQAz3q+Aip+bU4B4ln1T1HBvsj+Yuu38OxOtK
	 kI5q8pAt1nvmPBcwMsTSA0ZC+nX3M4jCGL6ewwG+tmroawoKPI38tKjEuOwSLAxwCYgQC
	 54gyn20Q0wg9N7XAE+Jh2BdS7p57c+1Dkm2htvAZo3oisPFJEO19U4GtWdP8ppVQPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bZkc1yIa;
	arc=none smtp.remote-ip=91.218.175.145
Received: from mta0.migadu.com (out-145.mta0.migadu.com [91.218.175.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A05606A32C
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 01:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bZkc1yIa
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dAI+V4eY5yEy3wbtuY7N6A4rF8sZuwwlxJSGnlp8nek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797557456; v=1; x=1798162256;
 b=bZkc1yIaDPxJOJIP9xgiu5E39m9pMv/xLiI5wJTG/F8bTqMMQQpASMH/7arnhbv+z4wwx6e5
 ysIMvOC0v1jI0k4SjSUMbVKzVbT9NmKjI7prIzjYLuxI9FJiQcuymIN+UhSAYIQ2WOllGy1TFDb
 cTcnl4Lc/TlaCNxh4PzLvrAk=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 806f548b4dccc01b;
	Fri, 18 Dec 2026 01:30:55 +0000
X-Mizu-Trace-ID: 806f548b4dccc01b
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jan Kara <jack@suse.cz>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	rcu@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Date: Thu, 17 Dec 2026 20:30:46 -0500
Message-ID: <20261218013046.3141417-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev> <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu 17-12-26 16:16:04, Jan Kara wrote:
> On Mon 14-12-26 07:40:42, Qiliang Yuan wrote:
> > freeze_super() waits for three RCU grace periods back to back, one for
> > each sb_writers level, and they make up most of the time it takes to
> > freeze an idle filesystem.
>
> True, but why does it matter? You don't freeze filesystem that often...

Not by hand, but device mapper freezes the filesystem on every suspend
with lockfs, which LVM does for each snapshot, resize and pvmove step,
and qemu-guest-agent freezes every mounted filesystem in turn to
quiesce a VM before a backup or a disk snapshot.  Writers block from
the moment the first level is held until the freeze completes, so the
second and third grace periods add to that stall.

Measured on the same 32 vCPU VM, booting each kernel three times
alternately, median of the per-boot medians of 15 runs, range of the
per-boot medians in parentheses:

  operation                  before (ms)          after (ms)          change
  dmsetup suspend, ext4 LV   32.3 (32.3-32.5)     19.6 (18.5-19.7)    -39.3%
  lvcreate -s, ext4 origin   193.2 (192.3-197.0)  178.7 (174.7-184.6)  -7.5%
  freeze 4 ext4 in turn      105.5 (99.4-106.9)   53.0 (51.9-54.8)    -49.8%
