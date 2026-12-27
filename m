Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798402370;
	b=uODxvX2/XxALYOglotGto05Vqg1HIxEkGzNk5hTYHvj+Nok1j58GMO99XGMOcikOKWjZ
	 Xxl5FF4TuEgQeyafEx8hpTO/jZxPthf7KKa/6tEr8ab5T0dpwq/iNPdop7kL1IzHxgMQT
	 f/+r3IJitLA7igoT0kyoFHoeqnlasnQMj7AoQQhBtbgaGYoDCJWVel+Wn23WpuF/KNc8G
	 eAobLSRKJTRefePRbEIbqpAyXxps6A/pFmCVrxdhhAKv2vxzaxgqW9+scuOxranNqxs8T
	 64a9gqv7512eUfxXVFDszHMtReTnv/fav0tXz03NEQpnmNJjASaYlp3a0KLzFAaIoDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
	b=ez8UQk7nS5xZOk+Aem47WHrqIG1PK4EaCnloM/afsnPk31s6noJEEEFsz5WMBT9tQDoq
	 8JA7IdknHBJ/06LQAAZ2uKLOSu3zK5MS9JkT41KO1cW+p66ABQKwN4GW2cRVnl8P3YFOL
	 arE8kcYOleYf+oWKPeNVVJRjiHtDNoNFcc4lY1YHvL78MMtf0aV1btglE13+UJ5YiLIlO
	 kZ27cpAHDnlDs71DnpS0iGwsT/ppbRjKfxE4KNiisjvV4QjqfjdTjs0nnEUu36Re5vbrG
	 3jpBLNzVXNOmGdameNkBsZHo+4uyCK0IEDgKdHIyH0WXcEF2sO8IqItRZnOXKUqUSgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=poPSiVEv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97412606A321
	for <bridge@lists.linux.dev>; Sun, 27 Dec 2026 20:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97412606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=poPSiVEv
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5908122a12.2
        for <bridge@lists.linux.dev>; Sun, 27 Dec 2026 12:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798402368; cv=none;
        d=google.com; s=arc-20260327;
        b=XZ52obyOXkG5iMfCh/s9kxZ+7jdOh64hS3I1QJJlUDyeXo2imMn3p9ZlF8fgd1uCOt
         ZbB+S/DGTMe4R7v9GLP6Kub1/bjwQy1kZIL0iJDzaAGHzZIYvPU46tvp9z4NrRRxoyxn
         vbHqgJr5EPBkriyjw0ok65giwGxAAMbpwd8cNa9An+/TnQZR/BD4qvvs1MoCxUQNJ+UK
         7xSEdghH+9KVXfVgZSXRmu5zl5mj0UOn7qN3/dzV2Im3M97XsEvprRXcNblIQFOIvhuo
         6/qqTmT+Q7umc2evmVLe1qn1XNWuYK7UmZKLuedjX8VZRWR2I5EJdwXFHlRAjVku250r
         Xavw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        fh=H558DJmU6JkuoNzV/HnxYqcGaGPwaLnOWimkYXPC+eo=;
        b=CucTBEWZ0w986UboW6E1ziWRdaRAq9TFpxvNn4oFkuVZQs/so85+fwfrLqxpyW2y3a
         0Jkpc5UzMOlOBLvvrLGEDOH6gg207kraAkU2iGi0qCQ2LbJxhvFQoO4EIDLOwiRqfZpo
         q4o6mvyE4iJ1efTff6RrdCv25FklhYPc5vv1K9klofDqa5p8XCNVEe9Laicu8vEJrl+q
         /g8y7gBxR1oA/+d1lTHCX/ufUtGzC2OF33RZe/VlMCZEh+Pf3if4c/liooLlFVN0gV9l
         FPQ6XR2UmHNT7wd3FCE6qXJbfqA6e6yInBLVZ+qWImbwRJsULyFBiZ6aCk/5sR6aumca
         lMZw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402368; x=1799007168; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=poPSiVEv5xOjuKxgbHBMkx0BjqYsR5jPfcEiFM1Ait+mI1vDX7XfUlfxwB6NaTvBKN
         HdwA5gaJ2CQVrnqzxDQhT7IUTUre7dmYGuQjR86iUslG+qo/qmOVz00h4sg92GGgCERb
         o8+HWNVl+z6jVNGa8ZHhDiVX6WAI5dEWBY+gALU9z9UFZfBVzbakrmq87kWjWKDTtKAO
         w+dnWVNih05Imy3YNWOghsjHUdibzaVg9+2dXePclykJgjNx9hJm4Uo0X3TjnNZFrepH
         iGW10/ES0M+xOJdhirxJ3I/mWJVHeks9LnjqT/al6RdCFfILSNfsV718O0vjWDup1C6Y
         AKqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402368; x=1799007168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=S0+ElOcwF2FblWD9FDnrVbooU4SOulUj6DLrvy6HwRUaCcQ9BKVTNX0ienLZ+PQ1zi
         FybHmdgkZoMV3/z3xUnWdRSdpUAq0/BDz7grfGllhoDuPDQd5D+zR3jLbWPLEeTBlDI/
         yKaknusTtSBTxGRXQCybJYz3i81wj7RbyaQOX1/iikx2JJQbEz3A1Nzl6bVOvwngFPkw
         7P6MMah0ot2Tbi9nGq+co3EWGMJ7bKQxePbz3Bmk3mnjs7v5U/mpzkjbqKtKkgp8ZPSO
         M3awnRmS7qlWx1jWvvPOzETbsovhWzRS7wngVxP/YM1dc2vvnIPr5XfiWWJIQXJIXMJV
         OzYw==
X-Forwarded-Encrypted: i=1; AL+hErEQ627/XXPrf0z1hkumRLeusxcvivuYXvTsRECUxPqWJCtj55E38Dv4+zz7DXqMROk0++U7bbs=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5x0YLseOLAN55XMxeZCX0dk4pN022PW/3n13vGoNAeLmCj65Y
	K57SwlVMAHy53i6sqmELYB6qQTdLgqpghfd0M3Y9tDs4IHAkJVTE78M3lFuxm9uieO618lc8xlZ
	MVxzptFE//KUArLEOCgTddYP4ck5Zm9M=
X-Gm-Gg: AZFdTZelWv8CQrTnPefuJHbHUoBzwFh+zOmWiHCuZUcxIU6LrXTUzr/h/O+tf4lgerR
	JlMU9ZhDWl6ziVecwVGfr1DZXnvxH/qqeNrQY0YQ0fCOlwZKJ/bmQ0g3SOOG8A4oxrVhpkZ5d3y
	45Z+J4UrxPg9yJoUFGvo6E3jNNdX8a4NiuMxkMBo4eiCqSs7PtAklzrVXoAdeTUvh1vIobss+h6
	PrXLhw7kZFzRx2595v0olLa+bX2AHZ01uuUSBjfUzoPSY4DyPgmhfFlNnxAmLAIilRilu4PPFhe
	ZaBN5wgWPGFvaTMBKYeoYYcPkZNjtUV+UnsTRHsYA+V2Y1f/2B/JkDLU3KdOzgEK5mT/3szcwn9
	jl7DOP3nT361/DpMS5HY3QPon7RO/G0sMvgCWiM68EB8EmzdxwplIAhLI4os=
X-Received: by 2002:a05:6402:3646:b0:6bc:ab23:9871 with SMTP id
 4fb4d7f45d1cf-6d2ff9c74bcmr8795877a12.21.1798402367354; Sun, 27 Dec 2026
 12:12:47 -0800 (PST)
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com> <willemb.3230431235903@google.com>
In-Reply-To: <willemb.3230431235903@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Sun, 27 Dec 2026 15:12:36 -0500
X-Gm-Features: Aa3M54pMzTXijYWHHbTV8IS6j4mbg3npIIoHju7mOsq-uxyZXer-Wy73HmIeYBs
Message-ID: <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
To: Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>
Content-Type: text/plain; charset="UTF-8"

Willem de Bruijn wrote:
>
> Juan Agustin Niccolini wrote:
> > A packet can carry a route of the other IP family, because code that sets
> > the packet's type does not drop the route it already has.
> >
> > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > and ovpn.
> >
> > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > user namespace. There are both reads and writes.
> >
> > Fix this by dropping a route whose family does not match the packet's
> > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > and wherever the type changes on a path that can send the packet without
> > going through there.
> >
> > Link: https://github.com/agusnicco/very-confused [1]
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>
> This combines a lot of code in a single fix.
>
> Can it be split up, a patch per root cause.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
>
> > @@ -6299,6 +6300,9 @@ another_round:
> >
> >       __this_cpu_inc(softnet_data.processed);
> >
> > +     /* A device may have changed the type of a packet that has a route */
> > +     skb_dst_drop_wrong_family(skb);
> > +
> >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> >               int ret2;
> >
>
> This patch introduces checks in the hot path. It is preferable to detect
> and address issues at the root. I think the patch includes a few of those
> already, such as in OVS.

I don't think the same mistake in 14 different subsystems has 14
different root causes. The root cause fits in one sentence, it is in
the commit message. It looks like one flaw with no clean fix to me.

Also, is the code diff really that big? It adds a new function and
puts it in a bunch of places. It does touch a hot path but it is only
4 extra instructions on the common case, and I tested L1 or L2 cache
hit rate to be 99.9%. It is not the most elegant, that's for sure.

A serious option I have been thinking of is to add some quick and
dirty padding to rtable so it is the same size of rt6_info. This would
reduce the impact of most of these into a crash at most. I have been
finding these type confusions all around.

> Additionally, the current checks only detect type confusion when the L3
> protocol switches between IPv4 and IPv6, which is a subset of the class
> of bugs of stale routes.

True

Let me know your thoughts.
