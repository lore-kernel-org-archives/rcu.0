Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478022;
	b=h/hulCQQXZORY3ExZB0cimm7B4+J89dEzcNueLF51NO418m1yhgB0F1g6ShWxpWBl9of
	 VBSVuFxjPGUluwp6I69fg2XAQl09kK6pKKX4e3OaSximSA8K8MMABcYO+/dpfOk/TTEjT
	 /qs5uevRx26hEss7MNnihrKb9sfE1KH6jq1Uul5TvOAIWADNXLXYcAw70sFTQDjQTSwUX
	 qX+s4nBprgXf1bdUMiks1PIFLyarDVgMIcguLGPVFkgSl4phvVsZCyLxaizIJ5ZkzKHlT
	 O8x/htrDNOqU+q7Q+U4WSOFRe7B9AVvyUDiowyZHBB4nP9LXgjpwOT5oIrvEwA3GEhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478022;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=/mxiYXgh8njztpOUbwlwq5gscVvuWAz38XZDcQnAJ6k=;
	b=P2unNTtkLUW0ociU6bE/aBTiP2yMV5RNYkFrfgnkm3mvSfrLMKETR+5ugBDJQc5kaTh4
	 pcEQ7THNH/EMWlzW8DdnVbduBDWx5PjEtvbORZvnE9BOSucg5hV8nMxXCxxqBvM04neAJ
	 CAbFmYmRutFLlSRN8hgMyStbv1buw+6Nl93mZFDlfJTgabQX2MpeUOyNLcpTNJTcLjr8C
	 6xVv3ZvNI8GhuXpw+BpPKoQspV5I5O0tBLzpdFfSysNX8+9do+2Nnz0WdU6gkETDJebv8
	 G8yqpFGx6J32vSo61i67jdd4IHJN6bdSrULLYVYFrXK1ZyakPO6u/YvUE8QkXCDJwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvRpKfOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B659D606A31F;
	Mon, 28 Dec 2026 17:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvRpKfOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9B41F000D9;
	Mon, 28 Dec 2026 17:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478022;
	bh=/mxiYXgh8njztpOUbwlwq5gscVvuWAz38XZDcQnAJ6k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RvRpKfOcSBwgdCf1H7EM1zyKd1i/v2gKFuwgg/gwjekWW5sEogh1BAQw7KwwdObiI
	 nKo6kT/7nF1HR3s2uS8+xdUr+Mj5O4brq0ydwcMcK0sG+2TFOCHMnZwSG95REi9VHu
	 iWq3M8b/R4fs6qygyRG6ReyWuhj1Bip0xTnn9tFULqEkBDi3FyiOKljHqV4RnAhs2W
	 47pF7SY0S31EtAZlAoLGGp2kfp8EFOIUCWd9EAdU468x/769ksRY+l2uBZkxBisJS0
	 U/nMAtGcCi6MTQZQKGQTQntZevmczNrBCJ8lHyto0hsK3p7PMhAIZ0j+Z3K14NBsp/
	 sg72p8H1fXsBA==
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
Subject: Re: [PATCH v4 0/9] rust: Add drm::JobQueue
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
In-Reply-To: <20261222101534.620641-2-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796783.342738.17709449404001101131.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:26 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> Changes in v4:
>   - Plaster functions with #inline
>   - Fix broken documentation links
>   - Fix NonNull leak problem. (Gary)

Hi Philipp.

This still works on Tyr. A few comments throughout.

-- 
Best,
Daniel

