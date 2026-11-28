Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795887590;
	b=VJQOGviMbtNgu6sC8P/aAZeOvV68t/CW76PDuhqEJ4N2mpraqBVrHo2mUE4oGFjXGVxl
	 /10fVm1S+WPKgWDm9GaFiIlgXKbt6xm7KblVraN5l/9Q+W2s26DbRmT58oGX/HeCRbYkt
	 /6lrtjYo45LMs6wGg6l2ua/vYzbX9ctwubgROhclRBWj+Htkj94bMFMZD6ZHupcBw1DOT
	 kpsQ3ev99Y7A1lHZIOywiRG6AURXzXKGZggvoxY6N2yi8MFDN00x5lyDyhZU6hhVhlkXT
	 Cq2au0E8PnsEwUR+uuvEhMtbzZNpu87UgpYq4cabO0ixKR5oZ7F9JcbjiPcW3CcrgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DPsvdnhtcQ/tR4f8xsM9lCoZbg2vyp43Jjo6UrqTse8=;
	b=Jh3OfNig5AeCUg7tTk+Hxancl2KQcaea5R6HOrAx1xquEk7iW+BA3aU1trtoUUWu7fqX
	 cZSgC/sYknVZIv597uA3zeEJ2elbTJRUucHZ4DfgY5vHfddRIbMiTC8sTW4a5TeKOGD32
	 UEJXGZG0DTH4gYrwEUXyWXvIhXfZJzseBDCBKISAcUH8UORJGL/ZfLX9qDKbwwT7FlsPF
	 S9n5TXi4XrfwcKRwMOKFkcXZ1SCkmqUjELy3flI7JiFhia+IT6YLRinYFEI1r4KHwCaO0
	 48jKrmAsar37NC4+UvuprVnrGNHGgMzJk4iCakj1eZRWJIIOTqnj3XB2Eqf9eOaTiLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/ipviWc";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0BD606A323
	for <rcu@vger.kernel.org>; Sat, 28 Nov 2026 17:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0BD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/ipviWc
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b402824d07so5874844a91.1
        for <rcu@vger.kernel.org>; Sat, 28 Nov 2026 09:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795887589; x=1796492389; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPsvdnhtcQ/tR4f8xsM9lCoZbg2vyp43Jjo6UrqTse8=;
        b=i/ipviWcrQbf050UlNPYi8iFBOOLA44Z0qvA0fkZVlHK6U73/wnwLXMG7+FjBvOzJD
         ebdm2E0c9GDzkERZE9mIevqSjmb8gFI3P6mZCv1m5pZjVuIVa3Zxt9n9uNXcdEhGSSGS
         S5NW7xaYgsssrGF4ZAtlf083GtHZeaOIeT5KqlWiubDQzp4K/npPRToo0UTOppjhGZSM
         N1MAcVJwYy96KdaxcMH95GL3hEWmRP6fSZdxb53ddyqUjHxId42GG4u2461y6avayZws
         6YvhV2P898BIgTptvTv1yIe/bYerm6GVSP5y3+fuEVEiImTvsOBJe9q+MUEsfG/QyNxp
         eFZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795887589; x=1796492389;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPsvdnhtcQ/tR4f8xsM9lCoZbg2vyp43Jjo6UrqTse8=;
        b=hqmhP5hBjlrIOojXGImZrROvesi5NK2SpjFVNEVz7aFN5i6YHqHo/WOtUXpU9L5EnV
         onDjViXBVSuO4tgtzQx3f41uWNtGWaHpQA7pN+Yrf8o0jVV3/PlIFyJKG6zej0XXqm66
         8XV5NWnQnbsbww14yjABbyIfQVUU4Nw0KupxOv6bl6LqpQaU0P5FRM6No5BFZHouNJj1
         tturGkqLz2mpYbxgQxw5XstpNTuGD8ovtwAfTysMTUlyU0h00+fzosiPVck7af/a3Jbt
         jf/aDu42FLbcb9dpwopL+9DGUEkL8irNbz1iEK6aes29IH3g8ephEAkYiB5gIb44bqp0
         PFLA==
X-Forwarded-Encrypted: i=1; AL+hErGiVseZ8rm/UoLAuzi3RjCUL/NZ/+VZY5DqRJjkhPDWmdvHenNYh1MGNrZgdFw2/5+fpIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z83P8gC5m0KxOrXLguHVS61jcrnTfRvmXyRlSj2og8fpFyw1UkY
	XPA9r/KiOkvvnUyiJLG4WnSMS8WHVIJxr/AvcYzoAKfGJ9bHw6sqDlJv
X-Gm-Gg: AZFdTZeUjpgUwgJLt173VeIUEVefuS4GGiYxSIk4PnwB0JObpg3XHS2qgMOpmtrjFya
	YNs/CUzidpGSHHpPKnYLG6fBC3ubgZf2rMY2KAR1X7WdzJVGr+HBUSa/4DX+xF4IQ9LvwhDt5Oe
	B6sOy+GieEBTgmyXW5Jgxtya2Yp62OB/VGRVbPMe68v+d9Yvi/to4+KF/VxbDUQrjinpNc2WtpP
	ftFX/2ETtsfIdrsozIdkRVRjQjO/QPIJbvA9rw3a8PWLqZFny7SM26zsz5PZGLG7zHH4qR8K9dR
	MwKj5sSKUhG9Sj8CHTTVh+qQqblM/v4LINNfOkHhmjRIViOYuPGd2VlbBJO8Z4LPCTRFQKAv/M1
	/nqrzWTYHBx1sz82q5L93ubUpqzb6xPu9dUobIPh+sKpSftgJwyTTqtxiHKB/l1Kcmvlq6kMnBP
	OyYN8/k+gHkXbTHLxjpRez7VLlum2thU6EKElZLdkTpX3FD+L4XzK97+qrbHeBqPYGTy2LtzfRh
	CEsMqUVdqlMAHQbNSwqV49kqlB1yTNaXZK/9+v5b3hEK+SAbguvT03l6qbfuyUOigXwe2jwnSKE
	osrHIy1wi1qqTwXe80lixFn5YEO6wOyTcp1f0KHw/1uq753l8hpzWbJRWo1xOrOPU+hKLsMXTrr
	ydX+9h1p4IjMQxqi3P/U7cFBLVROiYrTqRA==
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b41c8d9224mr27424178a91.10.1795887589397;
        Sat, 28 Nov 2026 09:39:49 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm46725942a91.4.2026.11.28.09.39.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 09:39:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Nov 2026 17:39:48 +0000
Message-Id: <DN710OLH9HHX.1ZTIKOGZ6L7LG@gmail.com>
Subject: Re: [PATCH v4] rcu: Mark rcu_read_unlock_special() notrace
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, "Paul E. McKenney"
 <paulmck@kernel.org>, "Frederic Weisbecker" <frederic@kernel.org>, "Neeraj
 Upadhyay" <neeraj.upadhyay@kernel.org>, "Joel Fernandes"
 <jfern@kernel.org>, "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng"
 <boqun@kernel.org>, "Uladzislau Rezki" <urezki@gmail.com>
Cc: "Steven Rostedt" <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Bradley Morgan" <bradley.morgan@linux.dev>, <rcu@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
References: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 27, 2026 at 10:19 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> Mark rcu_read_unlock_special() notrace. rcu_unlock_needs_exp_handling()
> also runs with .s set, so mark it notrace too.

Paul, Joel,
pls take it via rcu tree.

Acked-by: Alexei Starovoitov <ast@kernel.org>
