Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944417;
	b=E2jz5SoAN1agVBvaxIOOn6MT3kCXmj03pgwN/ubEsuDTYwWUBU1dOvPc/sNNipi/UMNG
	 2EkAucMqBSPPAgcymYezpbaGsP3TuLHbuahwW1UbRQc+/AClKYL7LfJA0xZJ3O5n+xnwA
	 4rw3SQcv2AHPyIzQYadg6oehHYbRDVR7QjThnS5lWPDp0Fy1yY0zlRuviXD0kbQZBUsIo
	 43nr0XtvcLLQMebPtWowC/4xDglxFW6QjX+pQgrrbKPmZ720WpipwJR9WXXfQ0Mi9UGC1
	 ssLVT/5Sr1iQQQNew1E6aezOPKefGWuMS9wYQ/Twa/Qch6/908qlfIPlOE71oujtjLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944417;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=6YEQSXNHVH4w7oK0ewATC+fQCVG7QJn9oWhfk3x8veo=;
	b=mBuB59p9LAm3OS0u+eOTbIRELbhNtZT9VibolIp2HupO6upVIIw6CVb8BXhEzcQWmpPw
	 cTRwDQJYOU6lxL/n+Txz5+LML+qZNHek9zFOb/QV/LLvdxHicNfGCWPUwX0yDnhiN9UsQ
	 32pjvecN1WqOd4UTnYK1w4GzV4mg18PSUheJmL85aXYeECCxCMLMyK4yV6M9tO5v2EJM6
	 MSDTwoeKY+z0lFs42PxIw2zL/QZDhxSaK4ZwNrIu33/pDh3/2IhBrfAMkNwAtBXRgxmyk
	 jpAyJlMLp2weTQDQjNc3/B+gYZNxMxaUgOMJ0G3xhZYRXigR+641voRPagRjmkEZ7Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=YFHZThY2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.138
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021138.outbound.protection.outlook.com [52.101.95.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AED606A334;
	Tue, 22 Dec 2026 13:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=YFHZThY2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVmgy147sZOxIFiiZ3lZWhGWlKvDrF4kKT2r7Y+bLcoo1jWDQL3XyI6ABBPBlepK07G8u0NjfId3wHM9dw4oRvVGu6elvPUJJoqfYZME0OGWKADkCiWttQ7/j3FhMEYt7dqI0fRYM1vBPme/ehoF7Beqps2MkdIAFp8waMrkwm6jfSB2SFDOtflwNjp0Jq/RbPtEI5oQL49qlE0i1cz+oVL+0nU2jDSC6wMNBP8NI7Jb8z2RU7XnYn3dFn6E/ExkgsnEUbCtPBNEwNI2U7Ad2K6ZA1pMQS6YDMszmxicDPhrhoe6BQMXqgmcoR+KfBFK49GBW/tiC3wOo8QPEogPaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6YEQSXNHVH4w7oK0ewATC+fQCVG7QJn9oWhfk3x8veo=;
 b=w9wa5JCe60gh3rZhiVG8xzWOk6LycTBO+L5MqSiPpRTXZCwiQ2iXbskFuVUJikjmojDm+iVlg/YNO/v5YinQisx1tOjtbLGeajbB/FLTkAB2B90QYSj47PqnVGXipz436iTSh9cM0UzPe8UvNDJHRCh9Bnan/+zk1N/RZyacZey8T+tAQsL/mmwImFHpS3XFdWeQn6MY9S/smJaH52Sl1Yr7+nLjWLS0GnfCJ4wZFtzZn8m7HQ6F8i7uYq8J3aUFDg3r7gHDED79m04WIIJYgDWKgLtXGzSLUoC5oLxxn241iKJcIBZyg0n/ekBi02kB6q1+FufaDqgxOsj3nabqqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6YEQSXNHVH4w7oK0ewATC+fQCVG7QJn9oWhfk3x8veo=;
 b=YFHZThY20YyZNbfdFgcnMqazGWGy7az+aulO2JtR+ipWkaPJ7ULzfL69yeKZjiyS5p614Jfms3wvrM1fH6gAvP12fWwlYm5if3p4GKhG5QrQmXHh7cs+DNXiHbVOFTKGDun1ycUmXZyPFE+Rew2YXP18+royg2wiWrV6B9ifaog=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOVP265MB8599.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4a7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 13:00:11 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 13:00:11 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 13:00:10 +0000
Message-Id: <DNRA3NO1PGKO.1GYFI3ICRM7C5@garyguo.net>
Cc: <rust-for-linux@vger.kernel.org>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <rcu@vger.kernel.org>
Subject: Re: [PATCH v4 4/9] rust: DmaFence: Don't drop on signal
From: "Gary Guo" <gary@garyguo.net>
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
X-Mailer: aerc 0.22.0
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-6-phasta@kernel.org>
In-Reply-To: <20261222101534.620641-6-phasta@kernel.org>
X-ClientProxiedBy: LO4P265CA0302.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:391::6) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOVP265MB8599:EE_
X-MS-Office365-Filtering-Correlation-Id: b403d448-a513-43e7-f902-08df602b836a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|10070799003|366016|18002099003|22082099003|921020|261102123227099003|261022105027099003|261026121527099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|261021123027099003|6133799003|5023799004|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	6KGTdgI5xRFpsp6mCUPvKONO6dqQ9FqBS7IODgsKswaMZYlIQ+lQdiPQWNVd0kX43CugRgovVnX1lY6BTbzrn9i9cgM24hONsC8tjcs84+YOS0j69S5+itiI0RvzuDXaVtttviZPxmhNTUiOAMOCPTt19Ncs/58PgA+UeMWbzxfRXSdJ6343QCOLwM/HyHl0wBO2gx0kYu9j+SKqiaG/xqaVel+3hp1B7tgAb3vx0BE8/s3iK2PDiKmkimBUsmmH4XM87y0BUw/wLGl/6j/FKVbcmtQF3C/pVFrWe07AdY6DhWQ/qtJAkAauvDqjAlV7meij3MHDiSHNubDJoFi9aMRnD6ig/06kkkqHk1vXN9t65onfw0aHd3C5XEUukNGxUm1MiYpo6/PvQgkEV0ENn7hvunrJjBW02KiHOBsvFTJGM4i79VEykVO+AZP6XcZwQeYBllYRc7BnruLT3JO4Pljc9YGvQn0GKHIub82PEShim+8A3gVmXN63N/bSw4BhqOuvGelKSt7htNnVjDq40cnbRYW8Lc98BCRxcHQ8zrfOQwgNLrj+e71N1vSjkTCmc2qGfJleBko16Hg/Ua01UTGf2FpJe3Qa5ItPHwtxNSlvzuwv0n8KU4TNIaYkcWfzyzmCdjwezg/LvZHqcgtZuzraAML+oFcbYH+FRDLSpOLgsaTLc8eFEF0DYYUyaW6w3CEv8ToIKKdpBwY/2VI8Vw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(10070799003)(366016)(18002099003)(22082099003)(921020)(261102123227099003)(261022105027099003)(261026121527099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261021123027099003)(6133799003)(5023799004)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFNobVZBZmsrV3h1MEUvWjU3akxlbFBPQ1I3V3J4NS9UUENIYVhOTml3RnlB?=
 =?utf-8?B?cXBBTmZpdEFYK091ZXhXeVFIL1g0SHA2YWFRcE9tdlYrb2gvTi90d2xIejZn?=
 =?utf-8?B?b29ta09ja0tGejZ6bGx1QnNNM2wxSW9KMlR1U2hwRGFlNnJaV3FhdVNNSTcw?=
 =?utf-8?B?UUpxcllGNlJzNDc3a3JYMHB6MWFlRnlSM3hnY0d5RHpYZzFUVU5WZ0I5VDNC?=
 =?utf-8?B?SE9HZitKS1hyU09XMURFV0tRa2VyS2NTcS83V0RGTjZqSnZYSDMyQm10RTZF?=
 =?utf-8?B?ZWJYTmFENjVsZXJ4MkM1U2pYVUN6cE0vYXBNTy9McEd0cXB3ZDJ1STNhZzA3?=
 =?utf-8?B?bEFXeW1MOEFDSURQZUhSNFk1TDZKZ0NYc09mWmw5OS9ORFE5Tkdid2plRUxC?=
 =?utf-8?B?SCtLN2l6cnl3UHpBVXd4S1VqWURSbDJuNXBEajQ1Sm1ieWlMeHdLcFJpdldS?=
 =?utf-8?B?RlpRK2JjUlVWdktHMjFmYnNqc3VBNWVkbjQxRUgxamR4S2RUUFRCL1JkTzgx?=
 =?utf-8?B?eE9mS2NEQVNlVFU5N1J0S0ZTTXFWME11R3FaR2V3aXpsR2FMNjhORnV2MSta?=
 =?utf-8?B?RHRrZnJCK2E5UnZxK1dXZjFUb25kNlFSWGtWZXRjL3RCZ25CZUxZUDZrdVU5?=
 =?utf-8?B?cVpFeENHOXlhU2w1TmZ2SGxJY3lkalNlRDlLa1htWjZPNHpzeFhGVG93STdx?=
 =?utf-8?B?eEoxcHM4YS82bDVrWlhwdEZjUEVXTkZLN1NRMzlpeHhoRGtJd0tNVGdIZ2JW?=
 =?utf-8?B?aXc3YXlXR1RXTmNMZ2xZSFNLNitGWC9aNnBLNUhaUTRUcWIvcGI1MG41NFpv?=
 =?utf-8?B?MGQxOFFDWTBDV2phcUhoSEcvZktBa0drWllNMlBFdHZISUZHWXdKalg2RjYv?=
 =?utf-8?B?bnZSU3kwOHMrSEhWZmo1NFFjdFpKbkx2Y0svOExmbXpJOUFTNlh1ZDVyUVMy?=
 =?utf-8?B?ZUhVTmZsSmxKMXM3MTN0c2swVHZtSkJydEs4VUVsbjBMd1I2VzRxNzhUZ1Q1?=
 =?utf-8?B?K2hPcWN2TFI2cjZFSTY1QWs1QlJQbHkxS3B2SDg1VUdrdW5oMU1DWWoyWld6?=
 =?utf-8?B?UGZpVGFvOFRDNEIrWDdQQkVZU3ExTnFkeUszUUNNTHpLQ1BWUmczZ2V0YjZ2?=
 =?utf-8?B?NlRYWlJWRkhjSVdPSTlBZGpIQ1VNOVl4WW9Cb2xlYWR1WHpkT01GY2xkN1Ba?=
 =?utf-8?B?NkovYTZuV2FHbkNyd1FBUFdmZFlGdkdPNTBGVGowMzl1cU9QS1k5eGpNNTNR?=
 =?utf-8?B?ZlZvWlFyOXFsV0NPT29NREN3Q1V6WHBuZEVJMGpxTUs4Ykhna1NKd3dmK3Fn?=
 =?utf-8?B?dGIySXM1cU0zNTQwWG9oci9tZW96cGdaaDl2Z0VVTkM0YzBVR0pQczNGdEdD?=
 =?utf-8?B?NVVZRXZiTzhVZmtHOTl4RkFOaEJZMUU3Ty9CSVdNL0UwZm5XbXVGRXVHZWRN?=
 =?utf-8?B?SUlnMjlvUXBydm45MWpXaGZEVU9UQk5lam44clFFYjkyTitiOThpTzhzV0M0?=
 =?utf-8?B?WVA2WTdhRVFMdUlld1d4cHdHVTByVDk2QjZ4U2NYa3dnTloxblN1QmJPd3gy?=
 =?utf-8?B?R3QrMVBtR2hHaFV2aGNHWDNuY0VLRlFKNVJCZThhY29raXppMGloKzFYZDFu?=
 =?utf-8?B?MDZTRG1PS0N6V20zRytBalg4RnRaQ1Y4VGtBeUxIeXdvWUVFWGxHNEVGOWhM?=
 =?utf-8?B?L1l2YUlBYTlOU09hR1lSY3pHRlVZUFNraHVHZW52Ny90OUlWT0h4T1Ztb3Jo?=
 =?utf-8?B?VXhOUTM3UGVNQVpTeVRCYkI4ajZSNkg1Kzd4RVJGeDRqQ3VCdnd3WkpoNmNZ?=
 =?utf-8?B?NkZRbnh5NTNaVVdvQ3lVTnZTQWo1YlE1eEJ0QytHWWpudnlIa0xnUWpmcUNn?=
 =?utf-8?B?VGczanRRM1BHeEFjYVQxc0srOWhlZkxSVVJ0TktHdWVsSVYyeGNFMm5kSFZr?=
 =?utf-8?B?am5HTHZEaFZSakJ1UWhmWnBIVStVVGptWEVmb1JuT205cmszOFgvalJIdHdJ?=
 =?utf-8?B?Ym4rL09UVXVzcDdLby9pK1Irbmdjc2loSzdBZ094b1l3TjYxV0pGVjgvVFNv?=
 =?utf-8?B?ZlJOZGNlQ3F1RXg2UkVKL1o2S2N3dGYvajZqZDJwbXl0eGdQS0xvZDhyZERH?=
 =?utf-8?B?dXpJQVhxVnFJN1JsbVQ1ZWRMc0RTTEE1Q2dzbmNndTBnYVc2UTJpUU03eHc2?=
 =?utf-8?B?VnZhVW9ucFBEaGNMMFdUR3BYWXhaQjh2bUJqUFgrdkhrSXY2YjBCVnpVbFR1?=
 =?utf-8?B?NkdYREFFUThWbzNOMmp5Mkx3SURvZk81Rnp5Rjd0N0w5YmUzVCtXR1pBNmc3?=
 =?utf-8?B?SHRUb2U4ZHVEYlV3d0xub2huS0VPaUlVZVJNQlFnNUpjZUx5NjQzZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: b403d448-a513-43e7-f902-08df602b836a
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:00:11.5531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8K2P5bZfpz/D4Oums0bx4Op3Mda6DmmCW3743eLC/8UG7cZguZlT/OKtCMSBsmU6Sxvi3BTw9nvHVZZEhxRH+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOVP265MB8599

On Tue Dec 22, 2026 at 10:15 AM GMT, Philipp Stanner wrote:
> The original design for DmaFence intended to comply as strictly as
> possible with the "dma_fence contract", which, according to some, says
> that a fence must only be signaled once. Thus, the implementation was
> made so that a DriverFence drops on signal.
>
> While extending JobQueue's capabilities, it was discovered that this
> characteristic causes - unnecessary - trouble: fence-data must be
> dropped in an RCU-deferred manner because the C backend demands that.
> However, fences are often signaled in atomic context (e.g., interrupt
> handler) where you don't want to drop, but signal as quickly as
> possible.
>
> Actually, there is no real hard reason to enforce that a fence can only
> get signaled once, because the C backend is robust against multiple
> signal attempts.
>
> What is decisive is that a) all fences signal and b) they only drop no
> earlier than 1 RCU grace period after signaling.
>
> Don't drop a DriverFence on signal().
>
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> ---
>  rust/kernel/dma_buf/dma_fence.rs | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
>
> diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_f=
ence.rs
> index 755b089c8610..d70cfcea94bb 100644
> --- a/rust/kernel/dma_buf/dma_fence.rs
> +++ b/rust/kernel/dma_buf/dma_fence.rs
> @@ -822,7 +822,7 @@ pub fn as_fence(&self) -> &Fence {
>      }
> =20
>      /// Signal the fence. This will invoke all registered callbacks.
> -    pub fn signal(self, res: Result) {
> +    pub fn signal(&self, res: Result) {

I think Sashiko's comment is somewhat valid here.

If we only care about not dropping, then this could be `&mut self`? All exi=
sting
code, by owning the value, would be able to use get a `&mut self` (maybe ne=
ed
adding `mut` keyword to bindings if necessary).

Even if fence internally make use of the lokc, `&mut` still capture the cor=
rect
semantic meaning.

Best,
Gary

>          let fence =3D self.as_fence().lock();
> =20
>          // SAFETY: `fence` is valid because `self` is valid. The lock mu=
st be
> @@ -833,14 +833,15 @@ pub fn signal(self, res: Result) {
>                  // must not have been signaled yet, which we check direc=
tly above.
>                  unsafe { bindings::dma_fence_set_error(fence.as_raw(), e=
rr.to_errno()) };
>              }
> +
> +            // SAFETY: `self.data` is valid because `self` is valid.
> +            let fctx =3D unsafe { self.data.as_ref().fctx };
> +            let _ =3D fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed)=
;
> +
>              // SAFETY: `fence` is valid because `self` is valid. The loc=
k must
>              // be held, which we acquired above.
>              unsafe { bindings::dma_fence_signal_locked(fence.as_raw()) }=
;
>          }
> -
> -        // SAFETY: `self.data` is valid because `self` is valid.
> -        let fctx =3D unsafe { self.data.as_ref().fctx };
> -        let _ =3D fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed);
>      }
>  }
> =20


