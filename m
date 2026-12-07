Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681872;
	b=oBvL05snfzMcYifdw3lnKoX9w049dco1sY08peQllcYqVCZVZFxr3xGWoeWz8WMY6Vfc
	 tFG4Cr1J4csEWyYTCqdDdxtQzou/ytpvgC79YmQkMOGYaoHZtij0TKHBQhRORmsXiGDTS
	 Yz2uuQEtHf7G+ogdg/SBy+4brGO6ezSdF6iu9kab3XBdRaajw1NpInsv0INPodbSrhHT2
	 ijIAdJLbkOXRNr7h7llnob0VvdlKSVW3fsRh5l2DkvHE9yiPK0WkRw8C2F+nL653M4jvw
	 /iG+xJysF9uwRm885zt0sJ0TKtzfCKXlhofdU7/bAKjUyjHGIsS+wKk07muy78jB4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
	b=BqMFCcgGaAgsO3msq5zn/0JYiTuXGvkd52Ln5ZZYKHujgwAHLfV57rZN4nXLvJeEgPLE
	 FdaoUq1L8Y0yRyXJw7bNPl0oqxkZ54pDjejQHOlUn/JgxidrgInpGpQDiEf0knRgGWDLO
	 9QrOBgClN99Jw9xhR4COotvHI5Y0E7ySuEfTXt71v5xSJ1teEZF65OxeCLDZnSe3zJ/QK
	 Uo0SRhNUasp9q7vTr+/euX9ATU69J4SZSNk/K3dMGa6vkAMU+UvPRNSvVDl0CyWfU1ztT
	 HwI+8uMOf1Ismb8IW/sHnnxMgs6sOqZSX7Zy45greyMRtW5W2cgfECIoXy9mdX3C7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KwbNwpET;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D622D606A32F
	for <rcu@vger.kernel.org>; Mon,  7 Dec 2026 22:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D622D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KwbNwpET
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so3831109a91.3
        for <rcu@vger.kernel.org>; Mon, 07 Dec 2026 14:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681871; x=1797286671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
        b=KwbNwpET++Xe8j4tYc5ApGAP0R1WO9tX3cMk1vSzqkzA+ENh6MAzbaskaQucTEh14B
         +kFsfYuJaAe4XoFjZr4lQ9AT7tzfUfm6yN7nvjScLNJOh9ZZPbNIybfipIUtdvLENBuS
         PRTX5NyGXkoYBA5HX4RewOz9jHHQvLQv10i5+pDX9Oil4eLcyNCOYYwDFT6HfTZIEVv/
         xn0u4y8NwQmBjfxHksY6/rd+w2dRErb+MXyYNNpv/0jqnnSrDt8rBP8XFuUL4BI3ZvWd
         nmXZjv7S3u6A8IzoYs4MDa6hV/iLJAcubJU+FUViF7Zqyq9JNUPPN2xNGH805MC8bWso
         X6zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681871; x=1797286671;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
        b=oaxuJF0BhBpRcGrTdXOjR/GmU9g9WK9QDnA5ZL/AZayMnJ8w9TAKSZS4eBiVjJ98Cb
         RKSncGzoI+RlozQId2cQzMazjOUkD6HuiVxoCAjlvyRsU+HN/Q4MQxFx07h/jMNXJlky
         C+ykZISstGS8RwKXWScleZCyGeFCo53eGLyyBqmRIpRDoRtOYeKb1xrhticXdpJ9pATj
         EPAVXVXNbD/oL/vN49cM2KR21BLc/2PxSlMpBE1/4byXXLbNwVINLgUzLeiNb4U4OrKe
         rTnkFIXIaOWQ7+VmB6ljDCBn4YBCTd60H396GTQFbOMRl+qUuxup+k6krHcWiTGOpPGz
         sMeA==
X-Forwarded-Encrypted: i=1; AL+hErHE30nBDJr2fPy5jYFraWv9N4ZlzHbxsmERasWLOQqCoi8x+K7CTqodGiAE2MDm4HfH9/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+NyRvSULEVqoDsw2acOXkN709rDx4OYWcUMU8KovceH2hIQqL
	nsg/sgaCDKZF42DP7GTzV71n9IlNol+e6MltcTBEVeh0RtptXteCwUIIuMOXDjr7PavUHBWUDGa
	WIOig5w==
X-Received: from pjwt1.prod.google.com ([2002:a17:90a:d141:b0:3b0:944b:61fe])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:248e:b0:3b7:e5d2:6378
 with SMTP id 98e67ed59e1d1-3b7e5d264fcmr3845023a91.29.1796681870979; Mon, 07
 Dec 2026 14:17:50 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:32 -0800
In-Reply-To: <20261105020104.2507083-1-dwmw2@infradead.org>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261105020104.2507083-1-dwmw2@infradead.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668083789.57053.17425982831334596424.b4-ty@b4>
Subject: Re: [PATCH v2 00/20] KVM: Use atomic SRCU for gfn-to-pfn cache,
 reinstate guest mode for x86 nesting
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, 
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	rcu@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Durrant <paul@xen.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, Fred Griffoul <fgriffo@amazon.co.uk>, 
	"Paul E . McKenney" <paulmck@kernel.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Kunwu Chan <kunwu.chan@gmail.com>, 
	syzbot+208f7f3e5f59c11aeb90@syzkaller.appspotmail.com, 
	David Woodhouse <dwmw@amazon.co.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 05 Nov 2026 02:00:42 +0000, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>=20
> Based on v7.4-rc1 (kvm/next doesn't have the atomic SRCU flavour yet),
> this series:
>=20
>  =E2=80=A2 Converts the GPC to use atomic SRCU, ditching the rwlock which=
 was a
>    scaling and latency problem, and which PREEMPT_RT hated because it
>    turned the rwlock into a sleeping lock=C2=B9.
>=20
> [...]

Applied the selftest fix to kvm-x86 selftests (it was actively problematic =
for
my test environment, I just never mustered up the will to debug).  I'm hopi=
ng
to get to the atomic SRCU stuff next week.  If all of the AI datacenters go
offline, I'll definitely get to it next week. :-D

[07/20] KVM: selftests: Actually deactivate the HVA-based shared_info cache=
 in xen_shinfo_test
        https://github.com/kvm-x86/linux/commit/91ae78e7232a

--
https://github.com/kvm-x86/linux/tree/next
