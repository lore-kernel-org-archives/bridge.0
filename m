Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124050;
	b=tYeZ8k/nqDUxdWLiIrbFsrqvWSICyYuzYe9IV2Ex6IGuuQqnYIUwu2FW3bv8gScrhAeA
	 V9HmFrDMaavSSfI3zd2vhKzk9ypgZ2dzOlBMkSffdtvSYoHOGWYearljhDRTFdtYST7wc
	 1MarLkRanllV+wPkQc5SQV9NvXqhNXKZ+0UEkvouKbEDFHQZcFQkhaLI0/DQlnuMInNc0
	 UUx3IsQOVmLRnT4xdVqYwdMw2oay03Q2RV8MjHoPbKhAWiFpYR1u/jg3BpwqFMFgn/jXh
	 8B4azBtkMhBz1GIAjFrFlomE7F6wdNTKYUXV35IMg+Xa750/PYMH/yk7OMfxyCU2gWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124050;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=++7TSw2wd+kkna0eztQ6MgINC69kJlIgZQQWFf37oJw=;
	b=y77X0VRY9yZxD3kOerX903FjxgPmU1yu06NtALVomszSjBIHluJTFGHSwKPR/0JFdnP1
	 g4ku21ziKZHRhVEQ9ON78r9gUVkVquzFqQQUw4j5xJjqMcUSF0VHzfasypCgWxubefPek
	 xnbQNKmcXfgvLU9YarQnsjaTxJ/2aZDBQ5iKXoOsyPCtC35LUsFESmMBtTRJWEdOi6UlS
	 780KmVmIjCQP7i7bodqb5TGDeijqKNLBM9KRtoLj5TRJ3uMCH9Pak8lP59RXcnXfQnzYE
	 iGD6RGPQx3+af+VUvkDPtqRRghlR49h+EhJJ5T2W+yDZTnc3Po/1Z9SUPIM4Xn31WNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqZuzHM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A73606A325;
	Sun, 13 Dec 2026 01:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqZuzHM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C102E1F01562;
	Sun, 13 Dec 2026 01:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124049;
	bh=++7TSw2wd+kkna0eztQ6MgINC69kJlIgZQQWFf37oJw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mTqZuzHMsEas++HFvgmehJEAvzzJ9tZaqEAuhKkJxE3Jed+Y5I8UdTYW1s+/osFtH
	 xlHrD6Q6RVDlAsaj3FeRFRKUnQmCnGfAvuP1sQqsBv1umizc7di5UfNvCMQFKe0zYM
	 QByEPU87bjMWEkmjfW2vw8oeuGHX2dgEys454aBHHR+I2TgYHa/C9vX5DQl3uZ68gN
	 hwQChVBf2BG9j70e+z8N+ffxnREoA6cN0DyTIqXDPRPDUFv4Q0EBGQ5+tMW+ZUcTzn
	 GRUoRhvd8e/PD52erwoXjy1ENmZlN/snRWCTKOrFiPvpdYGTENmHpBWUQZZmiu00Aj
	 DJqc4fVrG5JhA==
Subject: Re: [PATCH net v5 4/4] net: bridge: switchdev: clear the hwdom of a
 port that stops the offload
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: jiri@resnulli.us, vladimir.oltean@nxp.com, razor@blackwall.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, alexandre.belloni@bootlin.com,
 bridge@lists.linux.dev, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Sun, 13 Dec 2026 01:07:28 +0000
Message-ID: <179712404832.3136.9283087684890856251@kernel.org>
In-Reply-To: <20261212010142.3570196-5-koralilgun@gmail.com>
References: <20261212010142.3570196-5-koralilgun@gmail.com>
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

- [Medium] The patch makes the DSA RX tagger and the bridge disagree on
  whether a DSA port is offloaded, and the disagreement now opens inside…

--

net: bridge: switchdev: clear the hwdom of a port that stops the offload

This patch clears the hwdom of a bridge port when its last switchdev
offload stops, so a port that stays in the bridge no longer leaks a busy
hwdom. nbp_switchdev_hwdom_set() now skips ports without a hwdom. The
forwarding path helpers now read p->hwdom only once, with READ_ONCE().

> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 8de12d56452dc..52b51b8753f43 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c

[ ... ]

> @@ -305,8 +330,10 @@ static void nbp_switchdev_del(struct net_bridge_port *p)
>  	if (p->offload_count)
>  		return;
>  
> -	if (p->hwdom)
> +	if (p->hwdom) {
>  		nbp_switchdev_hwdom_put(p);
> +		WRITE_ONCE(p->hwdom, 0);
> +	}

[Severity: Medium]
The hwdom is now cleared here. If a DSA port changes conduit while it
stays a forwarding bridge port, can its frames be lost toward software
ports and duplicated toward the other ports of the same switch?

DSA taggers mark RX frames based only on dp->bridge:

net/dsa/tag.h:dsa_default_offload_fwd_mark() {
	...
	skb->offload_fwd_mark = !!(dp->bridge);
}

The comment above that helper says frames are marked "if the ingress port
offloads the bridge".

In dsa_port_change_conduit() the port never leaves the bridge. Its RX
handler stays registered and its STP state stays forwarding. The ordering
is:

dsa_port_change_conduit()
  dsa_port_pre_bridge_leave()
    switchdev_bridge_port_unoffload()
      nbp_switchdev_del()
        WRITE_ONCE(p->hwdom, 0)
    dsa_flush_workqueue()
  dsa_port_bridge_leave()
    dsa_port_bridge_destroy()     <- dp->bridge cleared only here
  ...
  dsa_port_bridge_join()
    dsa_port_bridge_create()      <- dp->bridge set here
    dsa_broadcast(DSA_NOTIFIER_BRIDGE_JOIN, ...)
    switchdev_bridge_port_offload()
      nbp_switchdev_hwdom_set()   <- hwdom given back only here

In both windows, a frame from the port gets offload_fwd_mark set.
nbp_switchdev_frame_mark() then leaves src_hwdom at 0, and
nbp_switchdev_allowed_egress() evaluates:

	return !test_bit(hwdom, &cb->fwd_hwdoms) &&
		(!skb->offload_fwd_mark || cb->src_hwdom != hwdom);

This refuses every egress port with hwdom 0, such as veth and other
ports that are not offloaded. It allows the other ports of the same
switch, which then get a software copy of a frame the hardware already
forwarded.

The other direction looks affected too. Frames from the other switch
ports (src_hwdom N) are now allowed toward the port that is changing
conduit, because that port has hwdom 0.

Before this patch the stale hwdom stayed on the port, and on rejoin
nbp_switchdev_hwdom_set() found the port itself in the list. The DSA
mark and the bridge hwdom therefore agreed in both windows.

The changelog describes this window and accepts it. Even so, the comment
on dsa_default_offload_fwd_mark() no longer matches the bridge state.

Would it be better for DSA to mark frames only once the bridge port is
actually offloaded, instead of checking dp->bridge? Or could the bridge
keep the hwdom across this short unoffload and reoffload?

>  
>  	if (test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags)) {
>  		clear_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212010142.3570196-1-koralilgun%40gmail.com
