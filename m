Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326241;
	b=IYuE/sK8xxdrUQ/nByBFLYW8I0CdE5Ij1yKkVlweUBys06u6x5skTvYnG8zGegaSBtlZ
	 gP/PYkRWu1evrK4bKWo71mvo/mocUUDperVbOXWX0VEMcPNnWPjwtHTo29Wdyiyze/3uJ
	 PT6sPQ1kECOEg9KN1RRXKClHozzfJZQVWd/oF79ESHDtoIJCQHNN4auYMAI8MIyRwq98/
	 g+13GnF6Xf3dgs5Gp8j2vWS8BP8DY/L4ea6OAW4aqPotaR6soyBEVGHIftkLFnV4LeHvH
	 c41kP4ju7GjiPOGot6PI6nAOsz0YbPw5gtiX7ZSz1SXrHt62AxEJi+/w7Zqbh4eZg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AaG38XkBZmRGRosaclReb/BZoXvXkEkwOfsOP8kzYNg=;
	b=zfUbtUjS8sqlzpabUhoOdOrrYXx462SyKWLB+nmg5Np4pJkK/+Vb4bOpq4Eor3PByJEi
	 ykRX361S9zL16VFTEIyOjBXAo6I9fcnlDy3ElR2vbgkWGEKP40cFg3BgLZUF9u9Upu7Bw
	 FT39PrkuV1t17+iE8oAtEDUoCvlQ9DVdk9iv+7m7FgsmywWcxd9sFsJehwibyvYMSBdPS
	 4dSpsC/8j6lH4YoqdhyKBfzoMiwHopwymLqw8jn/rw3PVCdrbbDD3NEdhKdCPtSDBHwco
	 YlPahhFTHRIrMeesz65ziLRKmXxbqF84Y3XbAfLZxbcE83pYuj3J4Zp2LyYFhaWtJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ggDXXFq1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244FB606A698
	for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 09:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 244FB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ggDXXFq1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4e8cea62795so236083f8f.0
        for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 01:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797326234; x=1797931034; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaG38XkBZmRGRosaclReb/BZoXvXkEkwOfsOP8kzYNg=;
        b=ggDXXFq1ks5ZOXnr6clUiB+lsmUm5/9tU5r2sdCJoYQ+2iuGwIQHut0sA0AZCTNtrG
         uGuKLoynbrKuG8wpi+Bv+2YBsCyB20K6m2rEYepPXf7C7DNTt0q0WHRAwRJEohWg1sUZ
         3o0RFUEyK+fLsSxDbwzqX34vQQFxryvSJ8LMxsZP2iAXFV4S3YaidWPdTk0MTEeR+6b4
         p2YbvzfmZGc49dfgo+tkdUiBVOcSFARBB00xj1KKDBfion8rhbCKxE6b9DnuaYt99rTi
         WJkkLUh10spRI/ZQhvNENBJIOLrh1vLrE19492bQ5tHOtzVKY1UMlwuwBFwOFsNZiUJo
         iTVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326234; x=1797931034;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaG38XkBZmRGRosaclReb/BZoXvXkEkwOfsOP8kzYNg=;
        b=B6kRfbvLDApty/9+pnd6SymmoypwtRYThDKyqWTcwjH+uxYx1YXJMBTWmRZudUJ6bi
         Lz8gjg/EzupVXGiXuIcuy0EaAuNfEqGly+DOKt/QISgsqsRhJn/UxM8w9gzSIzsAhnDy
         nFKtQUx47jJ5zjgVTSp5fLINmtUOJkIO5Y57b5xra79vp5cPC0J2lirCM42Sv7fucqmO
         lAwx9W+q+PkVDJuKEEz8aoBrbQ/y/SAZaD1/tyssG6kERjzvvmYyGqF5/lPbJgr1UfNn
         dKcTogTmjVfKkIt1sD+NsdAny8BHucwMx+khF7NLPUg84gSrcLD59wrmgx8r1/2ByQuP
         2BNw==
X-Forwarded-Encrypted: i=1; AL+hErF02rW97uHYt4kt707JSpopDubz/bx0bkAU8A79vqp0EQPLnbuHci6OO6FtQQuZhaYYI4NYkls=@lists.linux.dev
X-Gm-Message-State: AB4q+uE+lzHWnf4Z5E15PcAnxNnuTpWJrheWtYM4TzJO8xL16fN6oQte
	fldzM/xD7uo2FlB251j0qUKwiT5U+fr7S3zsCEVlzVTIU+PyrhQEQZmy9Rt90Nu/NLE=
X-Gm-Gg: AZFdTZeh9Wiwd2/xx+k64vU/FWS1JyxpOhRhCJNltGZWSVvroou1aT39Hb9ojBN9Ks2
	9wHgm5Y2MVIUFxE6TiUzCvMYwVN2PSynMVp/h52HNpbgtFr9eyMuJwEr/nWIo3/QTlQtdj4pihC
	Um59oCLryl1eyA5VCoeCDZxfvTN40DODtKZBBNQRzX2sXeahA6mtYdULkUb09CcdPk9QZcaYEzE
	RXjKtIscOkXlJIM39Yacks8k2Hsp2V9i1CUxtHfBkc6NrJUvuNY9AtgJGfHf/QCTzAVaeahr2hI
	o5dvK4h+pUg2H3Gf9oy2NyruWC6lHbI8m2eIKyCsL9dSzX3vRqD7atdnoxckLZQx8PUJyxt5hXv
	J8sxLug/OYyEVV31UNMJm1+lQnHdvs/FuymTYcXLKIwIRkODymUX7b57XQ8S3JgYP9elUKnaCfF
	mS9GwgIHlpcmizBcZGZ6pC4in2bXLhI/Q4lqvL7SWsXCqA/0Oq5YMfqbHkIWsooIXQ8T0a7+un+
	sf6MDih89jf027uRIs0XiGZ7A+WKYGqKQyUdA3bhUYp/rH6Pv4pdk/9evZPqk6kZfq0gbVyL9yR
	vr5+8H0unybIG0Ad4FQ0vd9i+sV50L+wTaoRI3MTUtDrkh5Ka8txS2ngqWs=
X-Received: by 2002:a05:6000:481a:b0:4e9:2177:955a with SMTP id ffacd0b85a97d-4e9217796b7mr2977153f8f.11.1797326234454;
        Tue, 15 Dec 2026 01:17:14 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm2330603f8f.12.2026.12.15.01.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:17:13 -0800 (PST)
Message-ID: <0daa4bee-f6d2-413f-8b4e-4b1e5457a0df@blackwall.org>
Date: Tue, 15 Dec 2026 11:17:13 +0200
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
Subject: Re: [PATCH net-next v5 13/16] net: bridge: guard ARP/RARP proxy and
 suppression with CONFIG_IPV4
Content-Language: en-US, bg
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, bridge@lists.linux.dev
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-14-fmancera@suse.de>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261213142444.4623-14-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 16:24, Fernando Fernandez Mancera wrote:
> Historically, the bridge subsystem relied on CONFIG_INET to guard ARP and
> RARP proxy and suppression routines. As CONFIG_IPV4 is decoupled from the
> core stack and made optional, relying on CONFIG_INET is no longer accurate,
> as ARP and RARP are exclusively IPv4 protocols.
> 
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
> ---
>   net/bridge/br_arp_nd_proxy.c | 2 ++
>   net/bridge/br_device.c       | 2 +-
>   net/bridge/br_input.c        | 2 +-
>   3 files changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/net/bridge/br_arp_nd_proxy.c b/net/bridge/br_arp_nd_proxy.c
> index f306cfbc1679..695510d43733 100644
> --- a/net/bridge/br_arp_nd_proxy.c
> +++ b/net/bridge/br_arp_nd_proxy.c
> @@ -56,7 +56,9 @@ br_is_neigh_suppress_enabled_vid(const struct net_bridge_port *p, u16 vid)
>   
>   	return br_is_neigh_suppress_enabled(p, v);
>   }
> +#endif /* CONFIG_INET */
>   
> +#if IS_ENABLED(CONFIG_IPV4)
>   static void br_arp_send(struct net_bridge *br, struct net_bridge_port *p,
>   			struct net_device *dev, __be32 dest_ip, __be32 src_ip,
>   			const unsigned char *dest_hw,
> diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
> index 0a1ce9e59a4d..8210042d975a 100644
> --- a/net/bridge/br_device.c
> +++ b/net/bridge/br_device.c
> @@ -70,7 +70,7 @@ netdev_tx_t br_dev_xmit(struct sk_buff *skb, struct net_device *dev)
>   		goto out;
>   	vid = vlan ? vlan->vid : 0;
>   
> -	if (IS_ENABLED(CONFIG_INET) &&
> +	if (IS_ENABLED(CONFIG_IPV4) &&
>   	    (eth_hdr(skb)->h_proto == htons(ETH_P_ARP) ||
>   	     eth_hdr(skb)->h_proto == htons(ETH_P_RARP)) &&
>   	    br_opt_get(br, BROPT_NEIGH_SUPPRESS_ENABLED)) {
> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index b5bd9d6808fd..1641ab547705 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -168,7 +168,7 @@ int br_handle_frame_finish(struct net *net, struct sock *sk, struct sk_buff *skb
>   	BR_INPUT_SKB_CB(skb)->brdev = br->dev;
>   	BR_INPUT_SKB_CB(skb)->src_port_isolated = test_bit(BR_ISOLATED_BIT, &p->flags);
>   
> -	if (IS_ENABLED(CONFIG_INET) &&
> +	if (IS_ENABLED(CONFIG_IPV4) &&
>   	    (skb->protocol == htons(ETH_P_ARP) ||
>   	     skb->protocol == htons(ETH_P_RARP))) {
>   		br_do_proxy_suppress_arp(skb, br, vid, p);

The patch lgtm,
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>

