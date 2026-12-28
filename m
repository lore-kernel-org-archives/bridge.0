Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467955;
	b=Wjmab1IOHKWqZQCSRQFyKi86uvfsxqG21rJ4g8XwZHHq0A5EF7sfCkmQUe7IeBUSDMpn
	 zMCR60tdMvMn8sjkBQP0OdH8Oc/A8Dr/ml66UzioQaauGFftDnDWli0NDt+x504lZI/Pv
	 x3i4uc8Y2OlHXJ/7tX39f/oE0FdLEirmMJnI/CHpj8y7CdyZCQzKJCS9py1YtTliGuFWK
	 AMblOyorwjNXs1ZFRo0Z1JRmVJj2A07hwWiJIgFAfumNWWyJv3vQBp2z97K/u9MaraowW
	 PBh0fd1ZUlCZ2S/lapUmgozRv6nh+ucnMko09rsCqJMLjYQznDSNe3QRZuBVpQeRJEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
	b=d00dWFB6qqqfWsJtiSxBHQwD3fkgUHPKuvLIGLYTuJHZIJv1ENejl5zmvcGsF+kltE4l
	 PB2Cw4ntdZ69dmULkPEmgNsXs6JAdl8hrYS2u9TNN8zXRSnIa7cPW4qhqudgGoGiP5C63
	 DOe+BWxPwlns4HbNXy0CAmS+8ZPdigJLz8F7+sDm4lWTjZ4X2VBS5V2yZ2115kE4HBQXj
	 hOwRA5i5crAgGkHKc1Nv3U9DSMzNMNggVCr/fm3Ma++yfDWSmdknVy6aZJYcU2nQdiA5a
	 4TgEGf108wPyiqPSyC55gzN9VVm4qHdTU6MSUsxL+AqFJZkRr83wUuG3ewkqEvZa2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="KrC6T/Vj";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407AA606A695
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 14:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407AA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KrC6T/Vj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so48347245e9.1
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 06:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798467951; x=1799072751; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=KrC6T/Vj+8V+4uwGMvjFQ29jQWIM4l7QXvpCpLP9ihmVc4dmSOkGhLgw76cv2h8+Et
         kLFuuKeUc+9VGEIz/hDB0xL3syIfuIisiJh9vuwQt9ob1vwXdocr6KH2zgl2X8uZn5BT
         ZRez7SR3o0WlQgdGP0M8TbkuXvD5plejj8QwtR8L2q2myB6Xomfg/fNCoNMQkMhJQbcd
         ygnOehFJu1i6oiHwe2N+qgxWw0+HJxV8z97XkLUKsG3PLB0DNyr/2Qvh9EFFrl1esZQv
         Ws3ESA2Noz3htn3PpxIvltoObPZphydaHPH0p2xI9BE8QDhl4IFnXZYCghsyJWKcEA/L
         qiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467951; x=1799072751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=GQ8RmAonxIepxyPR0UUBR85ABRa4x8nWT0k/3CvNhcaMf94h4p7V0Vye1TOd2PiK0G
         SHKmxsU82I4NiE6es0ianeKJnWCuDs7xf9E9HOqofF/56Fq0MtZTkOrpE40oPhBmLrga
         FTANAkkfnm6TF05Y5B6dpy2LAz5RFmx+tl2GqZtVGnrclWOJpjyjei8OGrDJTkBTyJ+v
         BdZks/Zwy9ntPzyTuWiZJYboSd0psNPXcRRSRlj930/qxtgT17+wAWQCUh/i0ir5Q8NV
         EyI4l8L2I92B7U2EkVzVK1mqfKVMx4NG05DRKFG2pMwjhGehxeaSF6QRWcS6uJ68NDPT
         NoPw==
X-Forwarded-Encrypted: i=1; AL+hErFNnta8zOTMpVZixcItGhmiAKveM+KK2fF2ojJ12+uQWXyjXnaabILDChGe3X429gbf0Gn+IzE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdM0dxaeiJ03sNvgc374GYrhLTYsIdE7ndOhUkTKTnDx5/Ri48
	a80VosYmkY4Y/FrckBbt6CZzpsZVnYZ7LtyeQk466MISQnBTndmng/gI0nB9JNhINgY=
X-Gm-Gg: AZFdTZcW//qpH+42AHsrb7vVijmtit/tljv4eAdsTQg4gmqnEvIxLA3a8RMnV7LA3VF
	RmLczc8wM5TRDSPZQfQZU44RBVnBu1V4rkIW4pwGhGt0vPlN3twr7VFu6Aq2rPjCbnVhGM45GLU
	+EZUgThtycE3eqJbfWM2nBtRyJjPV+4Q5zn/q6AJ0G4cgaFzVOgSFTArJ6WF0i/ashUktolizkp
	7PgkW9ZMhUnzXOUzdu6EZ22kbavQ+0wvNfatRiAObQ2TNlmFTf9V+Dg2szqjLkADG/t6yLVuP/j
	DwEb220gEffisnt1CVy4zfgD3Ph1LZyCC5lBnc7XbK10ey1yNyk4wfGp/WIw/FLBARSh/aYT2Ic
	CkXrYyvannlVWFQ/IrrypDc+F8kQMT3snMerzM3lz875X/JcvTUupFAHVbwVVexjg+Bk+x70dnw
	SlRcCf6wpqzmtlJVzu0R/bBZ6L3ZjiEe7+JPagwRMchO4yYeFAsEJsKc58RUgokmuj6N2lPjsPW
	Cy+8f2QGJSuW5pwU6lv75uR8mNjcLrJHmPu7C33X3YY4JMmTiJJ+3hKPI8bbQh/SgHrWSqp3asN
	H6bEl4mM77MUBkeNYlQCHg26/hmPxMRTRhXfUPbFvjGrXqPE7zHg75nUFjXGLUjP6xKnwB2HMbj
	51w==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr311279355e9.23.1798467951103;
        Mon, 28 Dec 2026 06:25:51 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm254313705e9.0.2026.12.28.06.25.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:25:50 -0800 (PST)
Message-ID: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
Date: Mon, 28 Dec 2026 16:25:42 +0200
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
To: Minjun Choi <sbfmt06@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shmulik Ladkani
 <shmulik.ladkani@gmail.com>, bridge@lists.linux.dev, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 13:52, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. If the Ethernet device
> is a bridge port, the bridge takes the payload for the Ethernet header,
> and doesn't check that it is long enough.
> 
> The ebtables targets snat, dnat and redirect write to that header. With a
> payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
> four bytes of the new address to struct skb_shared_info. One of them is
> nr_frags, and skb_release_data() then releases whatever is in frags[],
> which is not initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Drop packets with less than ETH_HLEN bytes between the MAC header and
> skb->data. There can be more, a VLAN device with reorder_hdr off leaves
> the tag there. bpf_redirect() and generic XDP also check for the header.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducer does not crash the kernel anymore, and ping still works between
> bridge ports, with snat and dnat rules, and with a VLAN device as port
> that has reorder_hdr off.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> The reproducer is not posted here, I send it to the maintainers separately.
> 
> act_mirred itself can't refuse these packets: redirecting packets without a
> link layer header to an Ethernet device is a normal setup, for example from
> ppp to ifb.
> 
>  net/bridge/br_input.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd90..4ec5b150ad0 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
>  	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
>  		return RX_HANDLER_PASS;
>  
> +	/* act_mirred can redirect packets here from devices without an
> +	 * Ethernet header.
> +	 */
> +	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
> +		goto drop;
> +
>  	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
>  		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
>  		goto drop;

Ugh.. so we have to sprinkle this check in multiple places because of broken ways of redirecting.
Very ugly, at least drop the unnecessary comment.

I'd fix this in a more central place for everyone instead of sprinkling these checks all over.

Cheers,
 Nik
