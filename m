Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673276;
	b=39qv0aQ6gjQG7gkv0rv5ZSHW/xH2Z2Ex+9BiBZdsVdM5ETyYLwo3xA71PyQFGqs5SRM3
	 mCSxzETdRW8Z/LQv8pw//TmXmlJnYgOI5NBxCs4GBuD/oBu69+7DyRif0SZfcqjY2OjJb
	 a6sB7alXwPXQJYhqwK//ub5HfEhSIUw6k46pIJ2FtufjHTx21NH6ctQ9p1PqTwERgILEu
	 jnydJTmAkN/t2FmyVZ3is8kX1/Y5sQ/35OsH53gzXgxnx9l+XjOD1Prr777WQDeYZ0SYA
	 6VYx7u6IABA0u6hAdFJZ5SSrLWKzYBz2e7odz5s65pgZCBzEcVUSw0az48Lw46k7ghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
	b=ike9ZApfX2j1XVTPZdwZ3s/AJjhYBJaAoT9PqiYmhKuNyH6+dF6taBh0uG38nqxejx8Q
	 0iK8LyenMNP5gAxAkI/YjaKvq5kIq3MxG9wW2LKBnnhA4A/u4iBLbnnyfMtyPC4mU+t2D
	 ylWiJjgEsJMPyODrjV7m0Kz1R2sq7hjuzfsEYVjC9Lv/uaRwk0a660BhIeGhyG5LRlOfs
	 V2VobQS36F5NUotv/nL9HK0Vt0sB+WX9O0N6zRpHXcDyz6HybTADU9p3ca1xznH54gmdC
	 +9xNpCusbMtxiRcC5CWVl9KVxp8YTETnWsIG2WfzVzFAvHfbjVC63ds8r42u9v8onOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVbvU3Yu;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF972606A31F
	for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 23:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF972606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVbvU3Yu
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso52336125ad.1
        for <bridge@lists.linux.dev>; Wed, 30 Dec 2026 15:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798673275; x=1799278075; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
        b=FVbvU3YurGCbcwTluxwjZvHLsrmtdNQJFDRqbA5rEPtR3X94snEKWBUZ4s2dA5EFVi
         QF72vSu1ekWf2b3ni/jbcW2i7sRXUVswk1iy2LHt6mXRAKuBjp8oj92XCQ/K+qpFLqAg
         RuodI5hmeinh5ibzZPk6ha/WfPw3t1mlttXIKlRfy7pSWHsN3xNL1/ieBnyzDDlE7CbE
         Vs2kFQDXVFSY1+dnugWpA2qmGododm0zlMytE0/tJkxlXw5Zwt/wNVWtmDAqk2inuSYF
         JomGQOYySRMpqkzGMH+sHumZVPvpAzHlyeNvRpfEn1xSYlqMaxVEUYuZ473joxRxVem/
         pUSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673275; x=1799278075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
        b=XaWr6XP4nNjyXv3WdE8JM/+fzkHEX8pRsVwnyWkZgsTxcbqJusdh43eW37MsHlPtUr
         dsvSH+qr/N3qB6GBHEuqG3SPdcsc6CO6cwh4tFLG0NtIRALDfFogp6JLlWMO7majLFGR
         /fe/eWCUx23BwSm24FONS6LhPFucZfgWAjGNkSVqo9rTRXfwutJkUY9hjrVlTHJLaLtz
         o266DtkkVdBV5pKn6seBDeIwbnu6mCp2S4QYen/l3n279mfygKk4rYAeuSc1c/6ynz52
         qqpB71xGk3p9kduzrLcSEdsQ+gZvSTznTTnR76fPL3sDD3amfua5VHYHtzzqCu/ftaCb
         L4Bg==
X-Forwarded-Encrypted: i=1; AL+hErFbfx6/wlQredq5mxaSwReBby+yIwd/tdFIJ1RUmP3AMV1mX1+PVPDjjS/sc1PEcD3EYz6MgtQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHoekex6sGIcHO+eJcST/2FKbH/O8t+TTzpvW6dQIfFNT+z77O8
	jW0sjMbMZ8WAb71xfBMKhA90oU8lEG8SbfuuP6JDUd+Wgt9XXG+9+wi3
X-Gm-Gg: AZFdTZdAplxrBDBwoDx0TwXuoCEB9JEneB2bvxcN3E/eB9+EXLxb4rPFzzeOXX/vr1K
	Ja4SUcUDwqZvSafjDqAb9GnNwFdPgNZWr4qmldkD/SxtOHd3I5Hat91/Kq0BSbKcg/JLUFspIKx
	F/3c0btG4lTEfEg4mHv5SFEI/SNIApsx36/u5dsNlFxr0BvwlCL+AICzKRU9nPUl9YbK73w/d5c
	hkFu50Xf/PSF4HQJO/z+X+QHgBpf6Jtn8iSQxL78oniGIZJeoyXlFpzRCYeZnHcPmYlXWZhi5jf
	K8rr82yNeQg6V65Al1cfuyU2sHAhWXiTI8InLd9kUm0ZUFzJBuriTQNcRYFDOPNdf+i6Mran3iZ
	Kbro+TpdbH44MSi7AnjdSJ16q2aq4OTzL+2J+WCT4DRGNbzI7aRRo67e02I0xv2XFxnPMhlRrsh
	ya+nyw4B7pquwkCQzcqQfj+wKvkuBYOb/F9Rb+8ECQLUfq5dVLw4pgInvKzM/sH4t4+Md2NKKPD
	pf9fk4AGKfydOiqUOlBSVnV9oMQYt4bCJaHSXaNr4ZbTDo24dtTrWPPc+bpekiRum7xOf/dGh78
	Z5uSzF1/uuh8McLGfRwWPVHym68Et0xlXoDSjE73gfmmcAUUUrus6w6bE3Wbp34N
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr214792585ad.34.1798673275030;
        Wed, 30 Dec 2026 15:27:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm231649245ad.49.2026.12.30.15.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:27:54 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Thu, 31 Dec 2026 08:27:46 +0900
Message-ID: <20261230232746.1618-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
References: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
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

On Tue, Dec 29, 2026 at 11:42:21PM +0100, Andrew Lunn wrote:
> So if we do need to add a hot path check it should be in ntf fwd.

I agree, the bridge should not pay for this. But mirred gives the same
packets to the bridge and to bonding, so nft fwd alone is not enough.
Jamal, would it be OK for you if mirred gets the check too?

I would start with only this:

- nft fwd, nft dup and mirred drop a packet that has no Ethernet header,
  if the target needs one. bpf_redirect() already does this.
- When mirred gives such a packet to the ingress side, it adds an empty
  Ethernet header instead. A drop would break [1] and [2], which
  redirect from a tun device to the ingress of eth0 and of lo.

Only packets that are redirected or mirrored pay for it. I tried it, as
a test only, it is about 60 lines. With it, redirects from a tunnel
don't crash the bridge, bonding or macsec any more, also not through ifb
or a shared block. [1], [2], PPPoE to ifb and an MPLS L2VPN still work.
What stops working is mirred from a tunnel to the egress of an Ethernet
device without vlan push_eth. I haven't measured the speed.

It is not a complete fix. An unprivileged user can still crash the
kernel with a filter on the bridge port or the bond itself that only
removes the header, like vlan pop_eth. That could be refused when the
filter is added, so with a one time check. A few setups are left too
where the device type doesn't match the packets. I would look at these
separately, and leave alone what needs real root or only reads.

Is this first step worth a patch, or does it cover too little for you?

> Does the qdisk look inside the frame? How does it know if there is a
> header?

fq_codel and cake look for flows, but they start at the network header,
which is set before the packet gets to ifb. So they don't need to know.

> When does the OE bit happen?

Below ppp0, so packets on ppp0 never have the Ethernet header.

I won't send a patch before there is agreement on this.

[1] https://github.com/nanmuyao-tools/ghostwire (README.md)
[2] https://github.com/1orz/tailmask
    (patches/0011-router-android-vpn-ingress.patch)

Thanks,
Minjun
