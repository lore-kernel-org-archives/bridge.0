Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785667;
	b=FrbINh31jGqV41X3ww6gsGlW3vg/29NcBkhMo9ixPWg8dq2eEilxKze/uxGdYXMBSU8C
	 dTtilFOESnYLcdVRhXSRaU3dAsP0xlPySSMZhtHK8kKYqSkt4BSKX8nz9CWZvc+drXBgh
	 rnjVSwCRF4wPRa0mQIm08tFtvjtXGMTcbeKSVPF7YZZr2ZqrJbk/QCbm6vtnQvp8tBudF
	 p0PqOYCad7Y3YjQLo/AA9Inbi9HRDSINMlmfg3oX7Jt2aJaLx3M/IcF+4JYKdKno4GHd4
	 AoWm1tu0e20CdBJqi9ij7+Clo0b3tHWNF7nFIGDbswMV8gvFTxWu1sDTsZvHQuxSXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785667;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fev6ENNfr9hoB1RvJ7lIF5IYp4YXN9cSzYbw9oXgWB8=;
	b=RaM5WLv4toW4Wj3X+JvCLg3tA6rNxEPl5HG6Kj4IE5oo29/wORGKe03rc1Qd9bQOuFh/
	 NpGTJbHTS8beSFcGuPB3xqby36s/lk6DABPdY6xZp1w7fI4+WgQSuW/QJgLoiPy3LXavn
	 LcZSYbo/cHdN1vFSKxTSuhea4XTOCBsknezp8kQKBNlqiAj1Pj8DqK5bjqe6dPNj4vPjj
	 AH52ykuNoyZIwuus0VMImju//PCyZzISfjmnQcqnUMXOIfKqc2fMTOuko6EFrogkDJHbb
	 avBsYSO7mJgqaylZYyGolarDpt/nXaTbaVrhrdxPU/TYk5ioBZfnsb/DMWD2819WctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GS5l/pPL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631C5606A31D;
	Wed,  9 Dec 2026 03:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS5l/pPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0009C1F00936;
	Wed,  9 Dec 2026 03:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785666;
	bh=fev6ENNfr9hoB1RvJ7lIF5IYp4YXN9cSzYbw9oXgWB8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GS5l/pPLSNFvtFr0A51eCC50rQgKOfXA/llag71BGJqtm5rHZLG+Bcg/4hIS5QoFY
	 grUc0vrAPjwwkbbFtexIuGEvXQDMKG5UTLWritQuEY2699F0yzxGtuyuNgyTq4H14s
	 J6DqbnX9bRWuBPqHOX/TFFf/IGbgsbm3v4iEWs5aK855djMa5+Gpls73D5ETHtEe58
	 2gsfzOfMk/do90MrqgaNs/M2NjyvNeZ6Vf650tL90dZi241b+pU3hAaiRCr5I85+4V
	 bfqnk6ckcOblWiJ1eazUBU9IikC2XUzJyqhNUaIUkDRQzHEFq07lAXKKu2TIIhFsKX
	 5QaHhJcFc6bhQ==
Subject: Re: [PATCH net v3 2/3] net: bridge: switchdev: count an offload only
 after its hwdom is set
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, razor@blackwall.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladimir.oltean@nxp.com,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Wed, 09 Dec 2026 03:07:45 +0000
Message-ID: <179678566547.3148.6652381234081284837@kernel.org>
In-Reply-To: <20261205024943.3657727-3-koralilgun@gmail.com>
References: <20261205024943.3657727-3-koralilgun@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: bridge: switchdev: ocelot_netdevice_lag_changeupper()
  swallows -EBUSY

--

> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -280,12 +280,13 @@ static int nbp_switchdev_add(struct net_bridge_port *p,
>  	}
>  
>  	p->ppid = ppid;
> -	p->offload_count = 1;
>  
>  	err = nbp_switchdev_hwdom_set(p);
>  	if (err)
>  		return err;
>  
> +	p->offload_count = 1;
> +
>  	if (tx_fwd_offload) {
>  		set_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);
>  		static_branch_inc(&br_switchdev_tx_fwd_offload);

[Severity: Medium]
With this change a failed hwdom assignment leaves p->offload_count
at 0. That is only safe if every caller of
switchdev_bridge_port_offload() passes the error on, so that
br_add_if() tears the port down. The changelog says this holds once
rocker is fixed, but I don't think ocelot passes it on.

When an offloaded ocelot LAG is added to a bridge,
ocelot_netdevice_lag_changeupper() calls
ocelot_netdevice_changeupper() for each lower. That function already
returns notifier_from_errno(err), and the LAG path then wraps the
result in notifier_from_errno() a second time:

  - For -EBUSY, the inner call gives 0x8011.
  - The outer call gives 0xfffffff0.
  - notifier_to_errno() in __netdev_upper_dev_link() clears
    NOTIFY_STOP_MASK and gets a negative value. That value is not
    greater than NOTIFY_OK, so it returns 0.

The upper link therefore succeeds, and br_add_if() keeps the bond in
the bridge with no hwdom and offload_count == 0.

When a member port later leaves the bond,
ocelot_netdevice_pre_lag_leave() calls
ocelot_netdevice_pre_bridge_leave(). That calls
switchdev_bridge_port_unoffload() on the bond, and
nbp_switchdev_del() then hits WARN_ON(!p->offload_count). Before this
patch the stale count of 1 balanced that unoffload, so the WARN is
new with this patch. It needs all hwdoms in use, so it is not easy to
hit. It is still the same situation the rocker patch earlier in the
series is meant to close.

Could the series also fix ocelot_netdevice_lag_changeupper() to
return the value from ocelot_netdevice_changeupper() unchanged, ahead
of this patch? And could the changelog's claim that drivers pass the
error on be checked against the other callers, or reworded?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205024943.3657727-1-koralilgun%40gmail.com
