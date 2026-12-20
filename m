Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797795727;
	b=q3vvfLMsxikOitygIL1N3pOOT0ImU7vBOei6ZGM2RE4rR3DMrNOrzbA/G2WHkH/ndDzJ
	 ord5vqGS4J9O115rDAGXafhJVaQMh5w7TH4XIaXpOHORpte0/64DbFOrxsyhzAC4aewKJ
	 drG0R+dbGhEZqsoAQTKeiHt7gn3tyH5aXql3YlKib5wzVyFnWKYxRe7zc3JzrU6KsDJcc
	 urFYPnazQcF5QXBOwJo1p8mkOW8TqIdDCVC3l0KEBZ37ByuxYVj+3rAvlEYGDiBmRxAPL
	 yYnnjasfKrWt9EDsEbUNVRb9CCtgV1bPLHxn5rpx0GWShmrDh6wz9J77CFLvMTxpvlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795727;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=v4FVlyk17by5HUGO9e2QOk1JmhTh5k8J1BoX0CNbwAQ=;
	b=idLcCFrKFoU3hXuTBo/RyaAWlstOI+oZVKOu/X+TXIA3bbliNkl4LSSLpsewdyfg2gk+
	 lZPDJXoEJtryUMI16SgyrzRu93nW7EymvXo0b0Kpz7ZQIJgfXz3Lr7mlofZgRoJ2r2dIO
	 c4mV+seGAgjcCUpT0Wz2udr0aXtvvlgOOgV5rVsjw7WasCqMFsa1F0M2QbBda9c1Oe4jY
	 k3XmrITGXaBYl8I/br19J5LI2nbD/NBOz6PsUZ5PHx6K9E+JE/Gqka5Vz8VlL8uZLKnmE
	 pT1Gs2LZO4AFIiHsuHC6u03QDyhsJm1nat4r70M368On3uQ4j0m2E8L3cEYjniEaJGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QqMzL4Ru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013056.outbound.protection.outlook.com [40.107.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD46F606A32F
	for <bridge@lists.linux.dev>; Sun, 20 Dec 2026 19:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD46F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QqMzL4Ru
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MSdnUoQBw3PZLQ35GNqjX7SKBefC1snFi7DxE6pB78j5QR+t4ITno2fmCHrDQg3m13vIRxId6USX86jt8rSf9Bih4i44fThZPvHSd4i4c8BsfRZ5pQby9Y3Jppgg6TGlFqABnUD87Uk4MP4JppPYd7dr7Yfu7hjIHYylOyGCjDIFpTrNAtHN9mYBRiGbUArc/GOoIcorULus870EURfk2h6N4sgCRStWLQkg5dfBhAUG69ywafRp4nlbi+A00fLuY95vTfNw6oEAlS8dWAVtelKjc7YljUOcxbF0EjWhRtU+VwL/jHgdGa4ow6J61uzIeB2YIKqgL6hmS1k/yl6hfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v4FVlyk17by5HUGO9e2QOk1JmhTh5k8J1BoX0CNbwAQ=;
 b=VQ0aIJQ+gTw4ax6SGSYKLo3HDg8VFOmZBOOGuf2wPHKP9t9vkpYRWrQLIiD2/Ug8XMQX1MN47w4Dz8k+v5phCoveX3258CJTCnnjHrHnSPm/ibhN+TN7iWfNR3VQsjPFUYF3pEUFwzuiNaNYMd4KQd0/iX98E4VNZ9v8LEeRQUCymqf60KajZ3V7p4BrZFyMjd4Jxp5Bjadk4/tHDs1iopuWxoRUAuF4LvAGtH/lIhbG4XayJ0iwidiH2yXWTw9E9oUY0uTcNN5/D73rXg0GrLoQ5Vy5QMZwVxRNcq5Yj09K+LkdkSkfreu5U1DiwExAbSe3dvZklx2JgsPJTlUM/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v4FVlyk17by5HUGO9e2QOk1JmhTh5k8J1BoX0CNbwAQ=;
 b=QqMzL4RuMczC7mU65Rtuq6znE39wwAVawImwT/xCW93m/mjUVsk2/LLALnsjGQoLFjDxlvqPKyqZ/mQ0Jsm/YJrcMSo7Hi2znRno/wwSDgtAj1VNA2ndZcwft/GS0Bf2cXVtIVD161j04avnYNuVK6kVJs0t/n9s89b+NC10tb801ZLCLuUEz5p7d81c4I0IcmNhZ+cu02M4IVSOskQ6czNbd4usD/VYw/D6Ohbl2TEZdS962DHP1XpDntuXDr1quI7FPlAYvlArjjkNZRjsBvuDI1cCO9PmgiouqDRCVC/ZY1DPsNO9vshnkHAZvGQ0lB7ptHVg2onSiVJYIglVow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB5998.namprd12.prod.outlook.com (2603:10b6:510:1da::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 19:42:02 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 19:42:01 +0000
Date: Sun, 20 Dec 2026 21:41:53 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: cheng-zhongliang <codelogic@163.com>
Cc: netdev@vger.kernel.org, bridge@lists.linux.dev,
	Nikolay Aleksandrov <razor@blackwall.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net 1/2] net: bridge: honor fdb_local_vlan_0 when adding
 an existing VLAN
Message-ID: <20261220194153.GA629342@shredder>
References: <20261218123613.12752-1-codelogic@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218123613.12752-1-codelogic@163.com>
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB5998:EE_
X-MS-Office365-Filtering-Correlation-Id: f70bbd6a-396b-408b-633a-08df5ed15167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|3023799007|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0WTO+e0c1HDWuX4abTx4XfsYIXo04LxR2YyEmoxY6Lqohxh10RUMb22/vLQHGhlpPWYD1lPUBeyUnvbNvaetTgR97eckT7y1frWUR/U+4iuwNEna47JyBVDe4Xhr/bRawvJElUg8XayUDkJBwQuuPbNhXyiwwtjFdY1dANo3BThCunorxT0NuSTwp9hMRjihq+jNMOINthSXVpRcXvFOXAtJZlvTFco9sAOXZ0Ipb7UM7xvqglHMDSUOviYVd9TevRMRGf8YySk0vGIMKOzRdZDeBIQXhP7axC0VyuspbNryYJ7lqhSywgFqyhp2QZf26YDypx0fkR2eEn64Mz/bDTe0DwVl3fKDBD/5nsxyvZkfFObF0njPjHZW1z4ez4qJFHLe+g7zXaG9mELzxtrTawsOVluOWmW144Q14NncUdJVGI090qE8EBEayKCr3qKz7zqg8YJGJiCiNUHEqcQJIPUG3UN6veumHM74XNbvu5IKbsGROlE3Y4BAIAxmJZ+Hq9wc6wJyGo8QxKuxzUiuZamA4o5V7hghFLO47a/NQ00ZDkFsojaAwgDRfmSHSG8lyTOR4pthbC2QD3jvggd74/ibzw5zLQJ9/Ys+akCjHIh/GuLTYymTp+17mDhxJxeLK1DQmB1vGJEIsJUuUoRoBlXGbpaXI1UBEx1gmiLb07I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SLD8QO5KeAz3BrNI56fmuOBTmwnfCRS+7eDRaEYFikeyExSl5vtXn/cDh5d6?=
 =?us-ascii?Q?/mvFc4sVF8nRUDVuEDPutzkNaywPyJ+K2iXtAXp/eXeS/a9SZ7BJl8/jDptd?=
 =?us-ascii?Q?4cS1p4f3zE59OnyRGxnDcHXs5F0/l7e5MfIt9vV50Il45lsa/AFcPWkOGuvu?=
 =?us-ascii?Q?XUl3GHVg1bzCRKRti2RT5YSe2BCpthtXelBmcI4Z643NWzAeDdpcrup4CvZz?=
 =?us-ascii?Q?bM6AHiJyOZeJEJtKMbNDrjwffhW4XUYVu92aEUzwgGF0iyTDvL4pZBBJ94dL?=
 =?us-ascii?Q?KiNTHRQEK696rSEhS8/qk/7bC1A+kaFfsX7FhnLsrv2/6ah/d9kZINLnEknO?=
 =?us-ascii?Q?aryiTxDYKChp8lE3+2qwJ52hE2fuAbXRNt714SZ9yaa/tnRa9Iahv+ejKafH?=
 =?us-ascii?Q?DdAaxRVsnZEUzMhBi6qQ6IVkMCoXHJiQqdIOjbxcTIDhM1U9Fz/gcBDGmKFa?=
 =?us-ascii?Q?0zzLVjR5AcQh/UJV23ePqX5vIZIBptf43L8BNsgdFlhJ/Ko3HBZZsIZ9symW?=
 =?us-ascii?Q?/7Qgh9lfEKuZ7j3blqfkg+aXWYgf2YxeURuU1aNNAQ73xpTUOBey7dx22yxR?=
 =?us-ascii?Q?QC83RJjk/uSJPKqerOM+2MITNWYT8X+w+s+IlQDeqm27DRrnx5K0t01rbzom?=
 =?us-ascii?Q?42OA4uHvF23zAucrhrfkHgT8Wgpm8OPCLWI9Ye815Imr6v9dSflpAB48lsK1?=
 =?us-ascii?Q?W/LC65Z3o0R5L8TAceorPgSsed5eL27sDwK9EspQ7OL01wm0n46My9P1F0/h?=
 =?us-ascii?Q?J+39JNhg/JcDjs6sWiVXMrZOBhhELkQ43ya56q+253CTBNJaWQMZjga/gxmP?=
 =?us-ascii?Q?pD/eRSDckzvxx/fKEXHQgxvRGcR5cVhf+8QrzHckKplZ9J2a7m0TMF2/lU5S?=
 =?us-ascii?Q?ZEDDN4ApHwElXeDEsuE4JRx9ViEp78XUcU/6gY1juCvsumFP7d3m9YXnt40+?=
 =?us-ascii?Q?ggTDkFgp6gPaQKBJ9ezBEGLMpSMf9tGOrvcKcWe3PBGW/ZdYJy1kdoHFOGMb?=
 =?us-ascii?Q?5/0JpBjlxNN5wGZj1pUVzlilpOZgTVXTse4zeB6M+l/K/1X8p71yTfAGtLcY?=
 =?us-ascii?Q?q0ONWP3b4LxLsrpp3UTbZ3f3tyTwRK2sHAmb76RWzvgqDDyN8PWFSTxyvB+o?=
 =?us-ascii?Q?WUgzqaaKXyk15M2ymlyRb5961vydS5kUYVqHLt1xpmtCfEgtdXy3VALw2CGG?=
 =?us-ascii?Q?Cy+tgW+uTqEyCLtewdUR+dvGT3U4WPMvpsGDRx1FWP6mciTRTN1bOMymB+6P?=
 =?us-ascii?Q?mJTtiHeykUIGiH/bBNucJHoURJ//59no5XXOFTsJNhD9D2WZaZ0eaV7PKp6X?=
 =?us-ascii?Q?W3J+p3pQ+Vs5oJOBZsr6VcqDcHlIbMW70MpxIQFL/AA2WKK1prb/ZTSmtrAV?=
 =?us-ascii?Q?Ae9WdpoFrAZ1oXTa+ZNDU6Pyq0TpJSRr3q3ACi8h7zPij/ddzAZE2VJd8EVD?=
 =?us-ascii?Q?4RvdSn5I/C92b9scPjzl0FSo4HCnbmGZS15al3Xssh9Eu9TFv8ZN9UIcWq6N?=
 =?us-ascii?Q?hyof5YNxRjyQFjv+ig4BzRqH6MtMzAmFJGHPWv5Wjb8FI3ufOCMgmuoMGFH3?=
 =?us-ascii?Q?rvax/1nM/L1nfiS4ZjgRB8R3WjWyD8G0XcijhPr454GetFSlxMdzqqzNJQF+?=
 =?us-ascii?Q?wEpVx9Cuga25JCkqHDCuklV2jSRVm0b2EkHIlm9QHg9eTYZgeEy9ZvDMG1vv?=
 =?us-ascii?Q?cSrnch1etwc9OsDeTq+BjeXgu6wV65esoIuAfsY79LMGQPb3M6kIOUAVB+jN?=
 =?us-ascii?Q?o1wczCIDZQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f70bbd6a-396b-408b-633a-08df5ed15167
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:42:01.8256
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xU5qShUkjA3GKOQ2EQ3619zfD8c8JoVNuYl898HL6dYXiCCqdRZxA1EOd3QHUDs+e6APNGUc3YaKSkMld9TiRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5998

On Fri, Dec 18, 2026 at 08:36:11PM +0800, cheng-zhongliang wrote:
> Adding a VLAN to a bridge port first creates a bridge-wide VLAN
> context. Adding the same VLAN to the bridge itself then goes through
> br_vlan_add_existing(), which installs a local FDB entry for the bridge
> MAC on that VLAN regardless of the fdb_local_vlan_0 setting.
> 
> Skip this FDB insertion when fdb_local_vlan_0 is enabled, as
> __vlan_add() already does when creating a new bridge VLAN.
> 
> Source inspection identified the missing option check in
> br_vlan_add_existing(). The issue was reproduced on an unmodified
> kernel by running the following commands in a fresh network namespace.
> 
>   ip link add br-fdb address 02:00:00:00:00:01 type bridge \
>       vlan_filtering 1 vlan_default_pvid 0 fdb_local_vlan_0 1
>   ip link add dummy-fdb address 02:00:00:00:00:02 type dummy
>   ip link set dummy-fdb master br-fdb
>   bridge vlan add dev dummy-fdb vid 100
>   bridge vlan add dev br-fdb vid 100 self
>   bridge fdb show dev br-fdb
> 
> Tested both builds on the same net baseline in QEMU. The original
> kernel showed local FDB entries for the bridge MAC on VLANs 0 and 100.
> With the fix, only the VLAN 0 entry remained. The new forwarding
> selftest failed on the original kernel due to the extra VLAN 2 entry
> and passed on the patched kernel.
> 
> Fixes: a29aba64e022 ("net: bridge: BROPT_FDB_LOCAL_VLAN_0: Skip local FDBs on VLAN creation")
> Signed-off-by: cheng-zhongliang <codelogic@163.com>

The diff LGTM, but this is not a regression. br_vlan_add_existing()
never honored fdb_local_vlan_0. Please target net-next and drop the
Fixes tag. Note that net-next is currently closed, so please repost once
it reopens:

https://netdev.bots.linux.dev/net-next.html

Please also trim the commit message. How the issue was found and tested
can go below the '---' line. Instead, please describe the user-visible
impact. Besides the redundant entry, br_fdb_change_mac_address() does
not update per-VLAN entries when the option is enabled, so after a
bridge MAC change a local entry for the old MAC stays on the VLAN, and
it is not removed when the VLAN is deleted from the bridge either.

pw-bot: cr
