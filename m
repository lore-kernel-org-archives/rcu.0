Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944154;
	b=woRd/AE6zFBsOgl8+d6fFsOnwtKrIk74xy34xkjl6ZIQzunGiYHt6Yx7qqD2iyxdqGC/
	 8+kbsSnDOOfBmZ760SVldpoQB31t9uULx8KDh/Z8gemQM5/1uXgjK7T2AuGUdFO7IotVg
	 lDncgeRg9BwEWvYXZ53igttu6QgWor2T80S1W6uxcvlHqXwYxiAXziuikN0EhJQ3jsa7g
	 9SDxhwIAMgrek6VsioLdQcqiWpsaBMMk7RFaZuRuvBWjxsdmml7YViw0/JRlzXtN4dgBb
	 zwgqMpC3YLJ6DB6b1ql9GoNLc76rVH4UikG3ySXe7IAUOmEGKH25IVKJO+bjkqCkiwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944154;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SwhbjXrmUPDs3z+L6Y9PVISVzwfORXyAI4AidpjFLdg=;
	b=AS0fTV6ZXzr6tqt7nK3o2+L0719SzzkS8s/R+Bhb7ELuaVQsFQmXUk2nnPYNAWyW07TN
	 G1BmAlbwKzkkQNLFdh1HF5iujwIJW0H/Bnl/Kb9QBwqwlXa5FQWc2E3ksdaYM1ZQgYse+
	 X1o/doQ0ELo5Xt6p4SLwG548M2ixyTZi8ob2DkiAotVO5inDPQ5OIJgMWven3NoWDnFmH
	 jkXeA7nAXwkOT/Vb9L2epEg4RBvgohjr/Zl3H9JLGKfaNkOPKXDI+ktD1nmvG+BVBtzV5
	 s0uP37VOyKIe2SDPEtMGifufl7YaBoD5zJJPg44P9CuUsQUuI2NCBiOjXAItA/eG4uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=pwcu79GN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.96
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020096.outbound.protection.outlook.com [52.101.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65934606A31A;
	Tue, 22 Dec 2026 12:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65934606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=pwcu79GN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LnacD3UaLbKvM0J1OPm3/Yy/FjgAtw2f11vc4M/fkJ9GAOcfcLipUs5/MzRyf2sOaXGBHAO8+9EMCUQtmOAYbTmvwDwC3A+eR3Yf6Hkm1Qx0zOgHHr762U8C+gW9JWySNsd1QoT8NrhD2wXlR8jC36vdcv4KrlKdkqIj9CTEOU40WrhYWDAPWxin7AXnNjHw6ed7ryE5RZLhYyMSWvunfCgoed+hzoC5HvjVwy+oByN6o7UL7vFnxt1hPPXa25g8UcitknJg+uf7AnJFxTj2lFTBDd55YS9cxwaWhdd0+zjwN70Sr4dMP9QPuhjx3kbopoYDXGSzF5lVrHDxN1XzEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SwhbjXrmUPDs3z+L6Y9PVISVzwfORXyAI4AidpjFLdg=;
 b=N+sliFUhyXCETwql0buicZIYCUOtk6n7kwsUV/VWUkNEpSwKjefrO6mJV5yci5tqLKKwBDNdfZ4uNupQ2ekI0TTUGO8GzKG2leG/OCKT9uDQn9czgbyWkIS6n0zN5qVr5yLXvMc6L886POxvMdKslk2Q8oyogW0xIHTeCLo7nW1gexFDP6HBQFG+/NoXCIvpYIaYdCcbAf+T9GZxS/Brv75JOZNqZlQVp+9wPBCXMQ9PkMe64mfg8FRhl12wf8ppuFutXeAfc2L5w8DTeRby+/WYf45xa4NFXwWPAyT5bhtfJ7jeZ04Bxdoy6wjj3wBYn2xLupm8vsZS6XRdnnM+Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SwhbjXrmUPDs3z+L6Y9PVISVzwfORXyAI4AidpjFLdg=;
 b=pwcu79GNoUIy3faGFFKEaGB1X2CXWxqzGc3PjsObTR/EBVJcnPnVIO7rMyjkZtcd4vphjNjw+5jVcn9SdRJTPuPXGSOWvqF7n6WouD9sqJjjvUCgjOUm6g4PnmX0XnWNhb4swQ/a6T8uZcxue4fnVLBh7xdBoyb0BRIs+N1ShQM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB2752.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:147::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 22 Dec
 2026 12:55:52 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 12:55:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 12:55:51 +0000
Message-Id: <DNRA0CKUIJ41.2QO8PD0WH319T@garyguo.net>
To: "Philipp Stanner" <phasta@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Sumit Semwal"
 <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Matthew Brost" <matthew.brost@intel.com>,
 "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Frederic Weisbecker"
 <frederic@kernel.org>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Lyude Paul" <lyude@redhat.com>, "Joel
 Fernandes (NVIDIA)" <joel@joelfernandes.org>, "Boris Brezillon"
 <boris.brezillon@collabora.com>
Cc: <rust-for-linux@vger.kernel.org>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <rcu@vger.kernel.org>
Subject: Re: [PATCH v4 3/9] rust: DmaFence: Add ID accessor for FenceContext
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-5-phasta@kernel.org>
In-Reply-To: <20261222101534.620641-5-phasta@kernel.org>
X-ClientProxiedBy: LO4P123CA0105.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:191::20) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB2752:EE_
X-MS-Office365-Filtering-Correlation-Id: 52b91a0e-cdf3-4258-0e5b-08df602ae8dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261009223027099003|261021121427099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	O7sXxuefs+aBzlIiRkShzTlRvNv49qZXWJQAgm4ld7qkWkwyT3UyDk6/jJ1tN6RTXsgWCe5r4d8RPfgG4Nm5AZlzg342puJjU0h3+xS6L992OByTBBOUpFdaQGKRV7oL7IQ/hdxaNoVGMS+hHjkeodH3lR7v/w2PCPdlO0f8RYFXNtVdK3Jmnmyn2fn5sBXOJPYIPVOIq8ne0yudrye0NRv6eyyqbIi/Qplj0DoMqU+jHJRP17x1DjkCFL0mHG+DK94PGJH/zF54nKxU4TrvrPY80SHN0TxBMz8y1kwVg9VdtOHxVkQ054XWqhi/aRFK5ShRqLt6eMvB+03Z5MaYiRHLDQ6rLrSIHaaBqyXzTXLeGBYjeMmNfJhICLSdoiBFkrK+rEFXodcnA4cOxZdmrNf7lLAx7TgI8ctF9ynjtlptXuLc6HneDEM/lbM2uD1mH729ntjrYHi8zLnkOWOHS93Qi/8Oc1ZOwhogXqjt7zMEDtHsBo68vm8O8g8kECge6QKVHyJUUbEQTfhMPfmdqgLfW91i6P2AwYIwQmZ96dPCO5Hnpuq4OQYwHkYncluN3pABzJmx/wqnXxRfMn92fMnaFKci8zKelPkI8OWdxCRGqpnYissfn0NLK/BswEUCF8wYXukaFG2BH/ilbYytjSjclqH5rEdbHLvAh2M9BjXky82p70i7FqeXeBGYslQ+F1SR4GAGTb5wMJsx+kNh7A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UDdEdENKTjZOTmZPZW5YMnRpNWdQMUtDUTJhSTY3d0ZkVHBPSG9PNGNlTXRv?=
 =?utf-8?B?dGJtYU9idkRuSDRKUjFNU1VTMlZpSHhja2ZSeEw3WTcyNFN3YmFxcGFJaEta?=
 =?utf-8?B?WHNwaURWUVU4ek53RUFwVGRIODE4NzJSTkVSWGl1Rk5WWnI3LzFWQlBJRFFp?=
 =?utf-8?B?VFo0QldRNDFZUzRXVjRMT09EMkVia3JVY3JlclFZRjVIaGxuY2sxVnpnR05G?=
 =?utf-8?B?TEV6WklwQVVZT3o2RXJ5dWtMMG1Tc3FmdVpLc0NhTzhYbTZxbjhLUTV2RFNl?=
 =?utf-8?B?SmdwSkRrZisrQ3NNS2E5UVFBd3ByRFlVSm91UlpYVHRxZWpzS0ZkQlkya2ti?=
 =?utf-8?B?S1BEMWk5NXVtRXdvZVFlejFINU45UHJDRlR2M1FJU2twS2JheWxwV0NnWTda?=
 =?utf-8?B?V3d0OWRTRTdPd04vZWdXeE5GbnBaSDU0SnJWQjNybk50MHp6NUxaSmt3TnhF?=
 =?utf-8?B?SW9iOWNRdXZrcDRwaWdWcUVQdlQ3TGp2cEtsdDRwTmh1dFVDMy9KdVg4cDg1?=
 =?utf-8?B?N1BZR3lTL1oyR2g4WmFiTG42Yml5N2ZiVFppemRXOC9LK0N5L3AxQm1jclJs?=
 =?utf-8?B?ZWsyek9WUmVoUG51V2pXQ2Z1ODUxTGpPVFZJWklKTFFiWmI3OG1FU2VSQXRQ?=
 =?utf-8?B?WDZLenoxVVNjREd4alF0QlBxRTJoRHdFcHJJYld4V3hPN2pnVVRQMW41dE5r?=
 =?utf-8?B?YkVlWW9OYkxuSmtoQ2VEUXRIT0Jyc1E4TSthWktCUjNGKzYyenVVckpSY25x?=
 =?utf-8?B?a1NBWG5sNW1yYXZwWHBwZUdmQzU0U2YycDdJZytTaFpxcnBTUjdLTnQ3enZW?=
 =?utf-8?B?VmU2bzUrcXFmaTRqYnFIcmNQRkRMdG5JQnRSWEtjS0lyUDUxY1MzS3Q3MFlF?=
 =?utf-8?B?RE82SUhoK3NEaFIwVS9XTmxUR1k3bmx0QU00MndoWjU4QUYvQjNzZGowQnBP?=
 =?utf-8?B?b2t0c1hQS1VHUk01ZFBWeGhnTnA1Y0wyUm8yMHAwaDRJN0JWakNSYUErT3lo?=
 =?utf-8?B?clJpdThtL2FscUtBeUIzRW1ZdVVVSjdZSUNpSmFLay80anFmQkNwc0FGNEQz?=
 =?utf-8?B?Zk5oMm9aUmRXRUNoWFpxeVlKaEpJTHBJWXJBTURIUFNYTm1aWnZPdVhGdmtk?=
 =?utf-8?B?c3RNS212V1ZsY1pqUURvTVBiRWtuYjNEKyt2K2s0RDZ6MlFaWDdLNGpkc0Zj?=
 =?utf-8?B?SDlwYWlmemlpU1dXaDZVbkRuTzRRcHF0VXQ0Mm1CNUhPSnZuN1ZXTDZ4UjF5?=
 =?utf-8?B?V1BtaVhwWFZrU2dXaVpaNVBnenNMaGtlTCtNaUNJVWc5NkV1bUJsMUtQckdr?=
 =?utf-8?B?cDNOMTFSTkxJZWtDZGJNODdPdmQxSTJxYllXdzNTb1FORXN3OHVLVHBoYkRh?=
 =?utf-8?B?RUNLU29LUXNSMkZiMVllLy9McUlnWU1CdjFRUTlHcjFTWlg5dHhIUSt3dit2?=
 =?utf-8?B?Y01lUFh6NFRpQitVcTlGNk1ZTHRFTEJCcHQwSU1tTTVTTDhDK0docldwYUNR?=
 =?utf-8?B?OUtGQmFPR1NKZUhmQS9Jc3dkazZCNkZ4ZTFsaFdiZ3F3MWtiWG8zcHFMODZU?=
 =?utf-8?B?RzI2QW50L3h1UHU2b1hPT3ExMDZCRTRSK0hTcFVZVVRIVStIVGd6RVhkc3Av?=
 =?utf-8?B?RUxGRGdBSGtESEV2Wm5IT2ZKNU01My9aV1dDbmpMWE9COXZ0N3NMLzl4SzZu?=
 =?utf-8?B?ZW5RZTNzU0MrWVczcTNHc1R1WlBFWDIzUURKMFVJYm5PZFBHRlhjMURjRkpX?=
 =?utf-8?B?MHlVWnFKRFdRZ0NsdDkyMG55elRBS3d0aEtteTVNZEZROXpvZlhRQmFCa1pm?=
 =?utf-8?B?QzhFRFUyKzFVY1A4cEsyekpzNGR0Q0cwa2N6cHFnYXl2VFVqTmc3QTh3STg0?=
 =?utf-8?B?QS8xK1U2QzFPUlpBQXZOc1IzZjVkaG1welZxYmg5ZUtPQkNWcGo3K2lheGhZ?=
 =?utf-8?B?MENYMTY0Z0owdlNyMk5NVHpUNHJGTGh3V0J3WTNxNmxJT0dMc0hOSmdtMHZD?=
 =?utf-8?B?UjJkNE4zYTgxK2pvamZUMDFyNWY0NFovU1JXdC9saHlQeWJ0M0NQL3hYclVH?=
 =?utf-8?B?UWpVYytvbkNSTS9wREFwbVRLZ3YxRkhmQm9yaE1leEdGL3dJbHZxUmFSL05K?=
 =?utf-8?B?bE9MTDMxeHU2dndTd29SeWZHTFBzSUU2cU1jcGF4TmhtK2NJMS9IRWgxWmNZ?=
 =?utf-8?B?ZDhBUUMzUDVKVENJRkg3WHQzaWtMUW10UGcyYTJFeStXMWNWQW1DeVNYV2Nr?=
 =?utf-8?B?QUFSblRiNjk0b3NvYmc1TlFRdTladzBXRndkK1JETWswaHpGdkwwU3l3b1hZ?=
 =?utf-8?B?ajJtZ25CbWRhQXdiY3pqWitRdW5KaVdSbElPYUhYaUhkbVh3MnlBdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 52b91a0e-cdf3-4258-0e5b-08df602ae8dd
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:55:52.2522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ItIqosZriTYh01/71R6ax49erGH82zKuKcQaNQBbgkTEZ238gQbQWmwJlv5M/ezOGTa/ORZznW0k4jJGwfvg2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB2752

On Tue Dec 22, 2026 at 10:15 AM GMT, Philipp Stanner wrote:
> A FenceContext has a fence context number, which can serve as an ID
> field. This number can be useful for owners of multiple contexts to
> identify them, store them in an XArray etc.
>=20
> Add an accessor for fctx.nr.
>=20
> Signed-off-by: Philipp Stanner <phasta@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/dma_buf/dma_fence.rs | 8 ++++++++
>  1 file changed, 8 insertions(+)

