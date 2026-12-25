Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217683;
	b=qOQtHOjp5IJ7h2f74dx1JWnb7Y1lxfN2KzARaOABUPzCGAIjfmsfsaUQLH3E6yveJKS0
	 QBfEb/qLeKaMEAQiEILRuqQytgEwrHWIuucPmbtZWA6L0xBp5USZWB1AJ8AhRBZa+Lidg
	 eVK7V+wEuPi63HsSbmHddv6c+O/Dks269yn3C7K+19hDhbqXSWoxgTCA96k6q3SW22bLg
	 iCSPzq6a4S0TIoffS+/M/8nE/Qp6Yio9NekF2rxq0vej0iidDYmzuee4i8k+YEOBiPBPe
	 zohGKKSX4BkAAw+OBllyWyeBTVVhgzLiqokfGLHIK+qhFaHevsb3J+oJ4GiUaTylcRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4TVoTd+qgVisbzSwhlFw92//L9G0BcyhSpk7zdz40hc=;
	b=euN9pl/O/OiK06edlN779tUTaKhErZ4dj+Zez3FN6+45PjvzfrivqfjjYwkjd2bhiOq3
	 PAaoRrffZPlFoCBt8CZJQfJMTEVy9UKegm+kwiHyOWdKSJp0vAkZoQIpnZfzxYezZNOYw
	 kit8Pct0D1dZ67DYkxqu2sl0JluNGRCwJ2mex2HSXjP8S2rSXmKY8l6PhXmAVxccHLkih
	 fYUUwBXrxiwLxTDwULnROGLx8I0O9fDW1wcEjhq1OpLcjjvjWlprkCyu1y45/PGssJ0qn
	 jINKEHORMYCAlc0n9O4sOe1iuWVYpJUfZwB5W3HoYXK7/B0frLFcjAM3iPrwfBRIcMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ByjnZQSz;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444A5606A321
	for <bridge@lists.linux.dev>; Fri, 25 Dec 2026 16:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444A5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ByjnZQSz
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9547fb7cacbso756771585a.0
        for <bridge@lists.linux.dev>; Fri, 25 Dec 2026 08:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798217681; x=1798822481; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TVoTd+qgVisbzSwhlFw92//L9G0BcyhSpk7zdz40hc=;
        b=ByjnZQSzJdTkFujDqVAvaJKY9qNhaadHzBf2RfVjSgj2s6l+cnMpMKOL2pJ27a5GGI
         ZWt7CvijHxEXpcZeEtexQjxpTyBXLgGE7C8f8vEUqrX5tn84ULjXglAWW7TZsxOy5jYu
         umhR7QF4ofZoJaHgL+yYQnRvEO1NEpMO7PTkQaVPMruOqX8340UJiTHF4fopiB+ST1nZ
         sbZYUm0b9H6xs9Kuw64owwkdHc5YfBqX72ceZwh3GnCR9Kt/3T1rkAl/JHP1dxsH6LIz
         wEXlBEykG5u18ZoGIZsYyZVsAEncc+TtuwExJWKu+SghH82afM0dLuW6zHj6WLSwO/5q
         6QiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217681; x=1798822481;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TVoTd+qgVisbzSwhlFw92//L9G0BcyhSpk7zdz40hc=;
        b=DNVdP9UFZHI4mBxXvCKUR4Wx4Jb3yK/A/AQRUAIDgfNFaSQXDQQR+2q7GVlts7oT8K
         3WhqQcTFf5AL0gs2L/td/1mjjoa0k3uFpZdlCz1wdwxULBxyGFvA79xDYaQ4xdOwquwi
         fe54xy3Hked5ZOyRLLVeX31fMQwGf9l07E7/ANmRfeUhpY932NMqpmzNfsa9C6oR8Rhy
         D0rnOgZHLXLL/W7vPNNMaYp82NmSPdjK5UiFWdZriT+KpQN0fy+auwq86W1ZKmPeIrC6
         l9GOxY1atio4vGwMsgP+OsNOTXnetR0wqqCcifQlppfEijqJb2h/CdVkc1Q4ptnlfjyF
         ++Bw==
X-Forwarded-Encrypted: i=1; AL+hErEzDW63P/ykQSIuBrAm/dfi1sco6E1tn0Na7bONJASqsabKP6Fnp8nnae6uPASFgoWnDkemnn0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGiTLxYkE/yR9TugJPCI/qawWC+U4flV4X8gkGmfuh/0DGt6YOF
	dIJJHpPRVWRHdCDtse+38N1BzG1FK05mQ5NNhVkmjm8npR9UTZMh4XLFa9edmVSSrhfxXWLJKPa
	myZFiOmigMQ==
X-Received: from qknrb10.prod.google.com ([2002:a05:620a:8d0a:b0:94b:302:f222])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:31a2:b0:955:7112:6f6
 with SMTP id af79cd13be357-9562c0009e5mr2190473385a.81.1798217680840; Fri, 25
 Dec 2026 08:54:40 -0800 (PST)
Date: Fri, 25 Dec 2026 11:54:39 -0500
In-Reply-To: <20261223212209.39051-1-juanagusnicco@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
Message-ID: <willemb.3230431235903@google.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
From: Willem de Bruijn <willemb@google.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Pablo Neira Ayuso <pablo@netfilter.org>, 
	Florian Westphal <fw@strlen.de>, Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Content-Type: text/plain; charset="utf-8"

Juan Agustin Niccolini wrote:
> A packet can carry a route of the other IP family, because code that sets
> the packet's type does not drop the route it already has.
> 
> 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> and ovpn.
> 
> I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> kernel BUG [1]. An unprivileged user can reach 36 of them through a
> user namespace. There are both reads and writes.
> 
> Fix this by dropping a route whose family does not match the packet's
> type. Do it once for every received packet, in __netif_receive_skb_core(),
> and wherever the type changes on a path that can send the packet without
> going through there.
> 
> Link: https://github.com/agusnicco/very-confused [1]
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

This combines a lot of code in a single fix.

Can it be split up, a patch per root cause.

> Cc: stable@vger.kernel.org
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>

> @@ -6299,6 +6300,9 @@ another_round:
>  
>  	__this_cpu_inc(softnet_data.processed);
>  
> +	/* A device may have changed the type of a packet that has a route */
> +	skb_dst_drop_wrong_family(skb);
> +
>  	if (static_branch_unlikely(&generic_xdp_needed_key)) {
>  		int ret2;
>  

This patch introduces checks in the hot path. It is preferable to detect
and address issues at the root. I think the patch includes a few of those
already, such as in OVS.

Additionally, the current checks only detect type confusion when the L3
protocol switches between IPv4 and IPv6, which is a subset of the class
of bugs of stale routes.

