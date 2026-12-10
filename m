Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862413;
	b=w1XVUzS3ibmZ53u7gnH/VsT9Z5I2iwcV0zlU79QvuFI77iZhzJDy0xXe2Sz3608jBt0J
	 ypQIdnxhAliiHUm9FPwUe2YEutsg7RUU0ZFJGVhEqfhMg+F60/YchIGN8+i0LLM/3my/m
	 P4DK9K4y6DfI6Eoj7M4gejRwBHSajQESjHSnVGYOXj523A+xyR9rWQECp+0AXLqoi8jib
	 Fe+7QkqDDzIusNz33MUfLUbct2wrW64XkOyGNQwA/fwoLM/QLSfYwRQCaZEr/hBLCJR3h
	 SAoIZEPyEL/JerAuha0UAYwRzkt7Ww6dkLy39EigASjmcWRPO2GUJoR7w8DdLBlrVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862413;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=apAUFR/bDZt4Ln3ELFqmsZv6iEOUZDH0UMaFUp9c4xo=;
	b=qEf0GlUGxcG2u5iE+VvyxCvKu32vBt3/HblZ5AR+oogFa7Gd9h4eynLlxdn+j/rZzVVY
	 Yh7U1FJw4LlcVMwTOji2+tI/uEoREdSvRbKOBEr8eMLrATikqAP0YXQA9tp3IKcfxCKwO
	 Fng3+6a2EkkHxAqVGsLJNj5Yaxm6HDpy8A1ZmJTtTl00NbAyemqOWEV7RuhWEiLr8Xe+a
	 p6buThVd5KDMFLT1nlg7/5ESLJ+9HaCcG/NK/w5TDS3OB7OaBb8kTk03us4tWmUcFaEtQ
	 3qVg+UKD20vQzg+i12Z8JzWW+qPDNU+YmlpyguTnmqPZtnc2oNsSZmjJ0KbsQydiQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYcklMWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720B2606A335;
	Thu, 10 Dec 2026 00:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYcklMWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF171F00936;
	Thu, 10 Dec 2026 00:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862413;
	bh=apAUFR/bDZt4Ln3ELFqmsZv6iEOUZDH0UMaFUp9c4xo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AYcklMWcQ+NpNCEpqlSyCzo+JTljAPYxF1c03y32D2ulHhOA5GUhOhjm/3ah5WudM
	 BnFMrXc5qK1QTY7p8xAw/kUa/o8fvc2MWwNgABqqTphI2WHM9f5SwhPYcThRIeRloW
	 JTTu092ZecBVURassjy/SHB2bJNoK5Dc1X2dlV2esgFVHMqU+B93wIDse/a1oVvBgT
	 s7UzH28F2yHZhF1TSQxV6pJVLg8+0xnlnjcehUEvYXKGdAcHX0hZTmxku+dMPnv244
	 b2BIj21tZ+i5YCWAvh44UAYiRXfF1n01ge1qERDO/jlrjqHEZbXW1tBNg3HzKYlARA
	 mHNEzXe7afqCQ==
Subject: Re: [PATCH net v4 3/3] net: dsa: forward a marked frame only while
 its port is in a bridge
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 bridge@lists.linux.dev, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 razor@blackwall.org, idosch@nvidia.com, alvin.sipraga@analog.com,
 f.fainelli@gmail.com, tobias@waldekranz.com, linusw@kernel.org,
 paweldembicki@gmail.com
Date: Thu, 10 Dec 2026 00:26:51 +0000
Message-ID: <179686241175.3148.9713262205629675693@kernel.org>
In-Reply-To: <20261206092438.95580-4-julius@bairaktaris.de>
References: <20261206092438.95580-4-julius@bairaktaris.de>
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

- [Medium] On some mv88e6xxx topologies, this patch stops the host's
  flooded bridge traffic (broadcast, multicast, unknown unicast) from…

--

net: dsa: forward a marked frame only while its port is in a bridge

This patch changes three taggers: tag_dsa, tag_sja1105 and
tag_vsc73xx_8021q. Each now reads dp->bridge once and builds a
bridge-domain forwarding tag only when the skb carries offload_fwd_mark
and the port is in a bridge with a non-zero number. The check is done by a
new helper, dsa_xmit_fwd_offload(). Otherwise the frame takes the unmarked
path to the port the stack chose.

Link: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/ [1]

> diff --git a/net/dsa/tag.h b/net/dsa/tag.h
> index 0e1be1da4537e..b092c5605bdf8 100644
> --- a/net/dsa/tag.h
> +++ b/net/dsa/tag.h
> @@ -241,6 +241,22 @@ static inline void dsa_default_offload_fwd_mark(struct sk_buff *skb)
>  	skb->offload_fwd_mark = !!READ_ONCE(dp->bridge);
>  }
>  
> +/* Whether the switch is to forward @skb on behalf of @bridge, the bridge of
> + * the user port as the tagger read it, once: only when the frame is marked
> + * and the port is in a bridge that has a number. Besides the bridge's mark for
> + * TX forwarding offload, the frame can carry one set before its port left the
> + * bridge, or one set on reception and kept by a redirect. A frame that is not
> + * forwarded on behalf of the bridge goes to the port the stack chose. This
> + * does not cover a driver that grants TX forwarding offload for a bridge
> + * without a number: the bridge sends one marked copy for all of the tree's
> + * ports in that bridge, and it reaches only this port.
> + */
> +static inline bool dsa_xmit_fwd_offload(const struct sk_buff *skb,
> +					const struct dsa_bridge *bridge)
> +{
> +	return skb->offload_fwd_mark && bridge && bridge->num;
> +}

[Severity: Medium]
On some mv88e6xxx topologies, can this new bridge->num check stop the
host's flooded traffic from reaching all but one port of a bridge?

mv88e6xxx_port_bridge_join() still grants TX forwarding offload whenever
the chip has a PVT. It does not look at bridge.num:

drivers/net/dsa/mv88e6xxx/chip.c:mv88e6xxx_port_bridge_join() {
    ...
	if (mv88e6xxx_has_pvt(chip)) {
		err = mv88e6xxx_map_virtual_bridge_to_pvt(ds, bridge.num);
		if (err)
			goto unlock;

		*tx_fwd_offload = true;
	}
    ...
}

dsa_port_bridge_join() then passes the grant to the bridge without
checking dp->bridge->num:

	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;

There are two cases where bridge->num is 0 while offload is granted:

- last_switch == 31. Here mv88e6xxx_setup() computes
  ds->max_num_bridges = MV88E6XXX_MAX_PVT_SWITCHES - last_switch - 1,
  which is 0, so dsa_bridge_num_get() returns 0.

- A tree that mixes chips with and without a PVT, where the bridge was
  first created from a chip without one. dsa_port_bridge_create() reuses
  the existing dsa_bridge for later joiners. Its rejection check only runs
  when the bridge is created:

	if (ds->max_num_bridges && !bridge->num) {

When offload is granted, the bridge sends one marked skb per hardware
domain and does not clone it for the other ports in that domain. All
ports of a DSA tree share one domain.

With this patch, dsa_xmit_fwd_offload() returns false for that skb, so
dsa_xmit_ll() takes the unmarked branch:

	} else {
		cmd = DSA_CMD_FROM_CPU;
		tag_dev = dp->ds->index;
		tag_port = dp->index;
	}

The single copy then goes only to the port the bridge picked. Would the
other ports of the bridge stop getting the host's broadcast, multicast
and unknown unicast frames, such as ARP requests and IPv6 ND?

The old FORWARD tag for bridge 0 did not always reach the bridge's ports.
mv88e6xxx_map_virtual_bridge_to_pvt(ds, 0) rewrites the PVT entry for
source (last_switch, port 0). mv88e6xxx_port_vlan() builds that entry from
the role of physical port 0 on the last switch, not from the bridge.

Even so, the old path did flood the bridge's ports in some
configurations, such as port 0 being a CPU or DSA port, or port 0 being in
the same bridge. In those setups this change turns working delivery into
delivery to a single port.

The commit message says:

    A grant of TX forwarding offload for a bridge without a number is a
    driver matter outside what this change covers.

This patch carries Fixes: tags and is likely to be backported. Could the
companion change be part of the same series? It would grant TX forwarding
offload only when bridge.num != 0, either in mv88e6xxx_port_bridge_join()
or in dsa_port_bridge_join().

The bridge would then send one copy per port, and the new FROM_CPU path
delivers each copy to its port.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206092438.95580-1-julius%40bairaktaris.de
