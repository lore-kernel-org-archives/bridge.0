Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037275;
	b=Y59LJTvR3+wqCrXC0sj91Z2fa78397jTCZYq96RP+QgHTfb8IS6TFUrzrl8W75L1VROg
	 ouO7orWU4L6HCY8MnDjh18pEYmiyv7XY0mrHWzkQNCY3nzEbPCUj2ANP2iVy7UWoinYff
	 zx55bCf6KS0ljy6g24fDeuLG32gnt1M6QskNqd+W1EeVYRYnSHpwnuh08T24Xin3tBEsU
	 DJRFXOwrrW0Y7sixZmYMc8WNfhPybq9/rr0BT3uVg9ZOdT7TVj82zQYWjlTnsHjgL156V
	 hm+gnSKQ9NNP7/7qD52jMaBwBrKEA3ddwFRuKHNkEXzwGm3OtIX2BOjqW5Y1YutWy9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0kewREw5o6+/YYi3dxFlo9oIJcojOdC87dtcmo3KZE=;
	b=Ks/LLaGvDWn8q+kqkRHHw2+zsSjsvAb/t7CmZA7dnSUOOBHkRyE+0unyjn32JU9ZenGc
	 K1g09/sFTz9hmgMcpnKPYsFwbtBOR0y/Iu+9zQ0ABT8JQKAsvpf5j3F6T5MeWK9WO1UQk
	 RFTEy0uqc7+X8jCK4c8Is4XVCg+X9AMTx85ZOLGx6zWiPSJnc4k8RWBhIvSXuXakq6BR7
	 nMJr2+47a9tlM9Y2D6jzKKi2SmArrlMpJfQbDXz4tADRckPDGfzdeU2JsbzbOUsUdwW6T
	 Wz2x2NWJin5/F9S4sWqtGEfrbcxrw9ZGmdpZhTQbth6AzrCUA7I2Vq3I2lXlxCJDKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqfWc4Qf;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B1D606A325
	for <bridge@lists.linux.dev>; Sat, 12 Dec 2026 01:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B1D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqfWc4Qf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1328435eec.1
        for <bridge@lists.linux.dev>; Fri, 11 Dec 2026 17:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037274; x=1797642074; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0kewREw5o6+/YYi3dxFlo9oIJcojOdC87dtcmo3KZE=;
        b=AqfWc4QfB1ChhqGaFWRCW5sNhM8dexY+fnp8CvPHij11q7ZjIcepqWo59GPIrDntdm
         eGG8OePJHAW7pLv+2e3qB8cxyxSSJKH172EdcXwTX6J/pXGHWtGV06H07my/QghY5puW
         vc0Gjid7KEt52wTzVn+wJI4QjR9RZxQ6vAWIb0oXqhq3QVJEL5tDxjIr3DahCF+m1d4d
         i1TDuoUmjys8NOFgUrVEQNGcnjbVyxIwUHVUh0dqBlFaelxGRLOPb37wpwOrgcEpIheW
         UR9WCmhzrp6kQ52hI9lv0wBwCwUVEue06laSAVYSrsdO4Y7Kq4AVCIkZHmAOHDCmQXFa
         N9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037274; x=1797642074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0kewREw5o6+/YYi3dxFlo9oIJcojOdC87dtcmo3KZE=;
        b=RUfmVjQvODlk+47sKMLjjldThYK87BWaJp2ock54zUtucOs7z+xrAbPE+5JTs3fWow
         3MGXv55M7EXaIzGrGV97DW1nwpn3thEunsf6uWdXdTqQThqT5lqJazUM/YHbvDj+mA+o
         vvl0Hr1OEGLWSHG61G+3pELPjCMAJLulZWey7nbTLTKHPOOxyPONeZ4ZgLoiqWnPDO9v
         M3h4uF8BfEx1Xq9/TiJAeUWbkbe0M47aq5/3ckPojQBr0Fu+PTIgFOS+3PZfOO1DIeh9
         DlR6vxp9gFkJe6xDHLlofN81cDtV7FJaslrnZSzCiwcdOF0sSGTVRN1Bwj/GRj1DXNjm
         DL6A==
X-Forwarded-Encrypted: i=1; AL+hErG48/TIs/DOvb8ncK4hoIAsdDo/VjinSRPwBNxxADtdEM42SOb07Lnf+JXRQkgM0PY04Q2rDY4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHLppk33jGfz2qp1jWXi1ZKyUvaS+D/NA/Fhe6Aze4fpAb4TRQi
	ia9ZCQq7WC36ZHn0xWoAXuOucGvjTOcqfVvP+Z0yItb7rtNABMjcdYR/
X-Gm-Gg: AZFdTZf/3vfs/mzxETDEDO1h8Y8TxK1S0DXC/vJLBi6G6gIbeRI/uzjMbllg1wOgHqy
	l69mHrVvbCw6LTR6FPCXnfyDqJoh86xyFjHi45acPc9zk0JxQohqPrPNW2eKKbQ1ZOd5bTdFPvZ
	JIb2H6okn2nwK7apQoVRxi5ctplxo2jwSAsQ6Patb/xobL83feBAlVzbg8AuN5LhX8BiQaWo1wZ
	9B/mO+kJn0vAiwq7tQvVmQqYGe2hxpRQkCneBgRYpllvsGw8eueyA/lZlCuyKlmkSWGV5VwLNA/
	fdM0GaDYGMP1DkGQ8xkdI47DoIBRDxhn6UjXh7T5preOM3t0ljIQh3DtbVwRG/Co4Y6SkWq3Lp2
	aGWgSzM/07sytYNLePl2vtAKs8VCa6hiZE+999mcWk7Ydq/dUpcZll0QXV4Wbg9ffI49t+4K7gK
	Nat/y9t+9ygBvcopwdfhzPVueN6ZfbKWiiR0GE6qJqKgiioVj3Hq9nDVKya/Ctx3/rVqsx11WLM
	QH9blIAd15yxRVrjY9JYAXpzE2ULcmf+MnvymYu61Ihs9CU6NgeNJZvoL/CiZz/+n6qHVM3YWg5
	627TTCKuVx1eKxeQyKw6E3jkpVKe7FAkSXyumbAT1DmR75FDLbkRxdNIB2bYAL7jGviSLFr0iL9
	f3ut/vigLz+/bUvDfdgvJokot
X-Received: by 2002:a05:693c:884c:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-389f4879c0amr517345eec.5.1797037273710;
        Fri, 11 Dec 2026 17:01:13 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm1847821eec.18.2026.12.11.17.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:13 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v4 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri, 11 Dec 2026 17:01:11 -0800
Message-ID: <20261212010111.3569707-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179695299693.3148.17639003811288701136@kernel.org>
References: <20261210010815.1596371-1-koralilgun@gmail.com> <20261210010815.1596371-5-koralilgun@gmail.com> <179695299693.3148.17639003811288701136@kernel.org>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 01:36:36AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the message list dpaa2-switch as well, with a window from
> dpaa2_switch_port_prechangeupper() to dpaa2_switch_port_bond_leave()?

Yes, v5 names it.

> The rejoin through dsa_port_bridge_join() looks like it has the same issue
> in the other direction. dp->bridge is set there before
> switchdev_bridge_port_offload() assigns a hwdom.

Right. v5 names that interval in the changelog too. Each first join of
a port has the same interval on net/main, because the port has no hwdom
before switchdev_bridge_port_offload().

> The commit message describes this window and accepts it as a trade-off.
> Is the temporary misforwarding acceptable here? Or could the hwdom stay set
> until the driver stops marking frames from the port?

This is the point of the v3 3/3 review, and my answer there still
holds: the window lasts for one RTNL operation, and the changelog names
it in both directions. A test of src_hwdom 0 would make duplicates on
adin1110, icssm, qtnfmac and icssg. To keep the hwdom until the driver
stops marking, the bridge would need a second call from each driver,
which is more than a fix for net. So v5 keeps the code.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
