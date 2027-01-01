Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827808;
	b=fffdUm/5TKaHAsWQmyElFkXoGI2xIM38Nug87L5v1rB5xmyaWQjpyfc6Ugd+QqrsmPST
	 LUt0Y6ZCmnD8r07c7c5eD4rvFXpi1Cx+MMWzitcakZkl75kKJsgRWt8QWBKeP6oudOafx
	 /ZJQJGQXLdcwqF/HASLzAGVig3LDkAwCAQzDfSd5BSZQNtz6Au4y4RJCw5jKXdBykHBcd
	 CYB2xZCK0jDYqKCLeYNAaZYxJuqyOZRVEGUARYCSUzCQXa1+FW36XQvTFJ2QO/cEeigTe
	 mIg1mMDdIFaodKGQKb7akocxL2WfktpI5W+MBMlH5iMHl/cxPmV6fMFRut66vhPUZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
	b=q5vBVaniTsIQAWMr+/nsqRjOC6wH6U6gUO9iJrEKPBlXuI8sZPGufoUTXduWj7TrHlVl
	 A56lGdxJ2GRGn1CpC32RxHhzgl2rOO3CZXTETD2vikRrNHdgrT73zmap97ybprkiE7dK1
	 Us7UIeHtziGI5pZ06SZihVRedC/BB6PvVlxUagrxM+5aT2YxzoZ3k8uKaD+o/atrqCgNh
	 9A0fiHQQxQPBF5OWQdwho/CMKGlc+iCXN1nj8nzFfw5KGrJ9tVjetZIaovCkOats8epFh
	 T5V9b4yMPGdI5P9+qyxmxLp9Ica2Rn+YYKhZpOHCqeLMTykHSg7hahQ+oX1mGOpC0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXTkMOTN;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC583606A684
	for <rcu@vger.kernel.org>; Fri,  1 Jan 2027 18:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC583606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXTkMOTN
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10522498eec.1
        for <rcu@vger.kernel.org>; Fri, 01 Jan 2027 10:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827807; x=1799432607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
        b=qXTkMOTNyUudb6pU66AnNGGyGEFhoRsJnvhBCdB5Ebiob/tJ29p/qv6z4GwvoxjVUj
         UWs7AELLyWbt/LQQDd5gzp5kFB0uPNogbG+jFvwPcNMneqhIgJkzBaJrhccuR0tuYPDF
         6L89XX4l5DpsMqyoY2A1A0BC63pZ6uVOFXxT9lOe0uYK10tYu5QIhojtcYaqDYMg0wcj
         tdsGA99I+Hdh4p2FzJcntdJ7i2asg6wkfbEY7Xmx6uQybo3zQPNI+qRrBUyvHmaY2XjW
         D0qIAVqxwJfKuwaAAEdAVhkX4SIxzheR+SZQHAR7LlO2jOL/1kXgj+A7sIuJCFacLIS4
         +L/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827807; x=1799432607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
        b=BlKp23BvlF9JHLHkEeiPV/+dpBiGMCv13tIjmFOQ+RQxh5hWI/LeGBAaJvQ78FYWgo
         08dfuY9TsWHnNKln62TvgnA2smes6QG8P9yN/cV0GOwuJuKzTmro+iIeon4oBOK8y4rB
         IzPJNwWvuxNO2VAmFghiT+/MtdLvCkDF0ZV0+gQ043+F0Em65I+vB5GYwrJ+B/KLhXkU
         TU55kkvoi4IKHsAoLRvz7v+cN5Wq6MnmWvf14xpTSQslUWtA/KBT+AVds0eC8tw8GRMT
         W3EP96Qs5iLmoYABM87j3b9rY6H4d5yTrLLjqY2iRbHLptGbMz2CTAOggQvbKcO5L99L
         +ryg==
X-Forwarded-Encrypted: i=1; AL+hErH34sy4kitws+jsUZtZL07OTYzGRkOh155f8Lx+pepDyZ4cKhTbYqjG15rc1CGsJVSi/F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF32ywmLC2J8bUljL5dfrB4VHv/zObS30+Qh0eVptLDcl6UjRjC
	Ckm8EE+dxuGf25kbiZ4dj12uBlJ/tD5iYODxjZ2WZh/GFH6pefTJK6o0
X-Gm-Gg: AZFdTZduhCLJZM5b2kuyCcf06aZTm+aozcs7WaQOkvRneEavgQ2UhZXNpuqVSPqIRkJ
	7qxYrpM6oUt2p6eHsZtDDHkyYPd8AdbgRdFbrosG2iT6kIN0qI+7L/e+tbGmbq3vMQRUaf9XEwK
	soZGG62MqE1AGVVAUmrcF9JVKedJS8Nk6DiuBvOjXDBaokwPAbfCiYEX2DH79l6ILHifnJD+K+L
	3nPcrvcGo2lwVdg2+B8ecWIxmRUQv5cP1QJCyCwMAKD2Md3dv1xN5Z/N5pgYyxgk/SJMf/bJia3
	7iT3ot+46qCpFmGKNd7xHZmiHejC4IQU2dRx50Sk5/vCgyOtJO7iF91EowAevjIUrxBvwJADQnQ
	TVnL4VLGzf1lwLom7Qsk/tDGOzQhDoFD5+puWoJ8vZ34F+eSeyKPLMQ4QdT7EtEPb2lmEjXKiys
	X9UOmmzgBkVFL0XaZHagqN+LCH65+RrlNhOujyLKxz/L6pdnMy+urSLjXRBj3ZDwMq3jBi4k9Qs
	gZ0VgGuiXePPeGbcERpXphucWDyGRaC+ewjSEz0kcaPn4oJGNDf9EkOve07EolMG+Ub3XSNKr2h
	DAojX+SB20EIBf3GfV/votNCMxoym1v8OjvQEOlsVw0iFdWxYC5FKuwdhzQFkFcJqjEjHD8qFsc
	Y47W+pGzh0EFbIFw8sKvs9ZB8wNpTNe6GHyuGHkONB1PFvRG5B5Tt/NnA18Zx7w87lZBapvo61c
	98G2goKGr1stVKHjgX/rr5X4DBPJ2xTapceiwmyDZ/EvOgqfxOPWwjk4qys8NZR/PySDotfLCrg
	DfmrHF9z+m+qq+1ef6M+w==
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr48973157eec.27.1798827806686;
        Fri, 01 Jan 2027 10:23:26 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:26 -0800 (PST)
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
Subject: [PATCH 0/3] list: Extend CONFIG_LIST_HARDENED to hlists
Date: Fri,  1 Jan 2027 10:22:42 -0800
Message-ID: <20270101182245.1976-1-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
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

CONFIG_LIST_HARDENED catches corrupted neighbours in list_add() and
list_del(). But hlist_add_*() and hlist_del() have no checks, although a
deletion from a corrupted hlist is an arbitrary write, too: it writes
n->next to *n->pprev. This series adds the checks for hlist and
hlist_nulls, and two LKDTM tests.

Without patch 1, but with CONFIG_LIST_HARDENED=y, the new tests say:

  lkdtm: hlist_add_head() corruption not detected!
  lkdtm: hlist_del() corruption not detected!

With it:

  hlist_add corruption. next->pprev should be pprev (...), but was 0000000000000000. (next=...).
  hlist_del corruption. *pprev should be ..., but was 0000000000000000. (pprev=...)

Cost: instructions per operation, counted with QEMU on x86_64, median of 16
runs with some thousand operations each:

                               LIST_HARDENED=n     =y    =y with this series
  TCP connect, accept, close             39592  39652                  39868
  TCP ping-pong, 1 byte                  14624  14713                  14714
  UDP socket, bind, close                 6471   6474                   6489
  create and unlink on tmpfs              9458   9455                   9500

For fork() and exit() the difference is below the noise. The text of this
small kernel grows by 16 kB (0.3%), CONFIG_LIST_HARDENED alone costs 39 kB.

False positives would be the biggest problem of such checks, since an entry
is not added or removed then. So the code which changes ->first or ->pprev
by hand was checked, and the patched kernel ran with an Ubuntu user space:

  - network namespaces with veth, bridge, vxlan, wireguard, tc, xfrm states
    and policies, nftables with NAT, and conntrack including a resize of
    its hash table, with TCP and UDP traffic
  - ext4, xfs and btrfs on loop devices, and overlayfs
  - kprobes and ftrace
  - 73 different stressors of stress-ng

There was no report, also not with CONFIG_DEBUG_OBJECTS=y and
CONFIG_LRU_GEN=y, which both use ->pprev directly. With KCSAN I only ran
the network part, and it found no data race.

I also tested CONFIG_DEBUG_LIST=y with CONFIG_BUG_ON_DATA_CORRUPTION=y, a
build with clang, and arm64 including protected KVM. The KUnit tests for
lists pass on x86_64 and arm64.

hlist_bl, which the dentry cache uses, is not part of this series. I have a
similar patch for it and can send it next, if this is the right way.

Use of tools: I worked on this with Claude Code, an AI coding assistant
(model Claude Opus 5.6). I asked it to look for useful hardening work in
the kernel, and to test the result in QEMU. It found this gap, and wrote
the code, the test programs and the first version of the texts. I read all
patches before sending them.

Ievgen Bondarenko (3):
  list: Check hlists with CONFIG_LIST_HARDENED
  list_nulls: Check hlist_nulls with CONFIG_LIST_HARDENED
  lkdtm: Add tests for corrupted hlists

 drivers/misc/lkdtm/bugs.c               |  56 ++++++++++++
 include/linux/list.h                    |  88 +++++++++++++++++++
 include/linux/list_nulls.h              |  63 ++++++++++++++
 include/linux/rculist.h                 |  12 +++
 include/linux/rculist_nulls.h           |   6 ++
 lib/list_debug.c                        | 111 ++++++++++++++++++++++++
 tools/testing/selftests/lkdtm/tests.txt |   2 +
 7 files changed, 338 insertions(+)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

