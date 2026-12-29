Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575526;
	b=3gFft3vcCATK/zk/fNqasG+utyV1aQtaF5Lwj1s7Fpil4DI/QfxScdyeYj3k89yuvX/3
	 HrgfMZii7JAlcnqnT+y3A9N4PFUjXROiz9ap8pEaVupMWat361E7zTwg7d9Bpo9oF6N1W
	 VIReSHKfy0auzm2FA20jEx68TK4MwQ+cnPD2DKPRpWG0eBHzmMYV+XSa5uGq0BfGDu4at
	 wqcyYZILKLupZ6uuG41iggoVocxkAdec4HCEDQWF0koCZEeCKoHCurwn+/BlW/zmOK+4k
	 /Y4zVY50i8IJKY7/AHCZ9IpdPn/cBc6ka4w01sj80y+HNN5yO1S/ojipcrfhQxTbroA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XC7heNduS3l3Mif8VS9hJpos/Dlit1ZRCr9Dy3AxATo=;
	b=Lpflsgtu1YdLG62vwOa2xQxOisyQHFPgBQ270Kh7c4XEOWjHQ6kCfRKiA2iYXLNp948Q
	 esJD0HQ672MwXOy3zzazGAmDYVgnB561ZL/npJrrwtYZvOdeQf/l9YcsqM6FLLWT0L6vm
	 Dpy6es+1ZHh0QeuFUUJHsgmuBPdPRXDNH+1jz+ucUFeMjF+218D0ZlcWYKdWywBq0Mj1W
	 uTfSOEhDlJdrFw6KkhmPjl5WXAqLt2cUFaIG2jq8e2i/dY7wt2/AnUYNjn9WsQoFqXXB1
	 DS4kkmpHDti/eSt+m36lOqq46V+oQfcbb4kBRuaH47U7OqnUkgFnAWmCdy24n7UvJMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T29Tbo4L;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C62606A335
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 20:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C62606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T29Tbo4L
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso147493a12.1
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 12:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575525; x=1799180325; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC7heNduS3l3Mif8VS9hJpos/Dlit1ZRCr9Dy3AxATo=;
        b=T29Tbo4LZzejnVSpp++Uc2livBA4a4Dsg8qYDIjjYyax3eXFUSp/thXEwrDC5QSdQd
         RgZ8eG1AislRclsSeRFLuc2HYbVxUbJOju01kdDF0oN8cgW4ElXJ6cNsbSBvwDPSMoG0
         qK0YHE3N6TadAXd/66ZiLTwD6ms0gO1c5ep8rpxFCTmKbm2eV0ENC/ON9cMaug5nEpht
         PHKC/LgKBQJPS9yxoQJa7GuWcVsET0Php9447d3L3oN52Ru2lSV+KXlit0C0YDOPS+Ul
         lrnGsjutvvarzvnhSD+yRCsXOE0YPB1czVJplvyRji88CZggMwIpohErMkNyeXoCuxKd
         6/Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575525; x=1799180325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC7heNduS3l3Mif8VS9hJpos/Dlit1ZRCr9Dy3AxATo=;
        b=hbWNcaa24z66/2YDact84ERqbg/QEYhqaywKDOQUI9vHesW9AjEupg/CBhr/5w9W+y
         SRvBKnzjnD/a1qzzddWM/fXJVo+mElrzjQLsVLTKqSPnM3dkXf56r4BxhHmhjq4etTiI
         HgEIzY0OUkEC45LetYG7TFukGdPEZt4jpHmmq2+eBJxxn9UCcS6Bqh1LSFoie+KMz0sD
         EYvXlC6xFFsWlfrIdO/GQ4OwYVgX3erLt/jNeyKIXbogVKzs/Pl0I1bPBJuScSgcfLtP
         kt3ZYHbb0P4IllULikutzBbd6hRME73zwBmQBh+QioZsxvWRvld5MkFWexheM1u+v3dd
         o5Ew==
X-Forwarded-Encrypted: i=1; AL+hErHqhGzmvUIUYt80YQvUxSdfHp/HymS8bHIOiWtwbEPhKozWE6TkuPbPoi8NwYMWQf6IppgdN3A=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4Cb32SdNJ0LcAKT22kVzMZyBajVk1/ROP2FgL1LRU66bYQImu
	IJCuU9JMP4Ei8GyHj4CQ62i3/cThVExXHbiV3EhU1kLhC8usbVr5fusU
X-Gm-Gg: AZFdTZfIwpLpliRRqEbAYhw93+51urqPnrkE+TG91xirrh2W3sAScwtezbrcI5shi56
	rlAqidt209oHX5Ni7Q7lT3vOjT3UTRSuj/OiYY3Zi/rW3yBZJ2qsdwQKh7eXbDHNNrqr72LyrZu
	F5xmprvRt/ozJt/jf7P+qG+2RUMAjVWGRKVYOwAXlbhydD2qHuxPNHDXDYoPtxAQSvP7ezbInpX
	eS0qU7XouJrmLYCA/+XtUQeNxWQ4OTOpuM8+VnQpg0GBzTsxUYVevDUVfK4qdeEnAtMcMGBW6ER
	mpIvZLS6nY91ouhIo7zSOos915oIr5MhxAq27WvfdGwUX06dLC8ucaSo43iorNKrBb33rfd1vjW
	x4IYHhUAGuR9gQREU7iaIs/tepoQ1T5pckt6NyGcd+bR+fSpkJMaImsEsFhvIjmYNilxcLojZ2t
	TLhsNbbKjDu1eVuUokHcL3M2h9MlvRWk7M+XAVYOdGDVg5naf53pkg/R0looPSClVrAvrUDqR8X
	14M49MxvVa3OYVkNWIcEoDvhYeEXYKL0isBu//9PuK2xB0059PCtWvhKp9PysUm/vb+Rvm1VaZq
	GC+7UqT+e0iIjfehNR9UQCPFavPFuqJkih2F5ywAJ+WSZrtMMEmQdOF4FZGvh6QFFg==
X-Received: by 2002:a17:90b:2b4f:b0:3bb:719a:c088 with SMTP id 98e67ed59e1d1-3bbbb7d4b43mr16138370a91.40.1798575525356;
        Tue, 29 Dec 2026 12:18:45 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm49787374a91.1.2026.12.29.12.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:18:45 -0800 (PST)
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
Date: Wed, 30 Dec 2026 05:18:38 +0900
Message-ID: <20261229201838.418-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <241b562a-6331-47cd-bf38-d2ee912006fd@lunn.ch>
References: <241b562a-6331-47cd-bf38-d2ee912006fd@lunn.ch>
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

On Tue, Dec 29, 2026 at 08:28:02PM +0100, Andrew Lunn wrote:
> Should act_mirred only mirror CAN packets to a CAN interface, PPP
> frames to a PPP interface, etc?

That would break setups that work today. ifb is an Ethernet device, and it
is also used to shape the ingress of devices without Ethernet header. I
tested a check for equal device types: a gre tunnel can't be redirected to
ifb anymore, and also not to the ingress of a dummy device.

It would also not be enough. act_vlan pop_eth and nft fwd in the netdev
family create such packets too, and the kernel still crashes with these.

In the bonding thread [1] you had another idea:
> Can we move skb_shared_info up in the skb? Put it above the usual
> ethernet, ip, tcp header?

I tried that as well and compared it with checks. These are only test
results on net (38541e187605), no patch.

1) Space: 64 unused bytes in front of the first field of skb_shared_info.
   They are part of its sizeof(), so build_skb() and pskb_expand_head() get
   them too.

2) Checks on receive and on transmit.
   Receive: an rx handler can be registered as one that needs an Ethernet
   header, and __netif_receive_skb_core() skips it if skb->mac_len is too
   small. The registration part is from Nikolay's mail, where he also wrote
   that this adds a check in the fast path and helps only rx_handler users.
   It can replace the PACKET_LOOPBACK checks in bridge, macvlan, ipvlan and
   hsr, so the number of checks there stays the same.
   Transmit:
    a) in validate_xmit_skb(), one comparison for each packet. This also
       has length checks in the flow dissector, vlan_do_receive(),
       nfnetlink_log and nft_reject_netdev.
    b) only in bond_do_alb_xmit().

With a packet that is shorter than an Ethernet header:

                 writes behind    reads behind     crash in
                 the packet       the packet       macsec transmit
 now             yes, crash       yes              yes
 1)              yes, harmless    yes              yes
 2a)             no               no               no
 2b)             no               some             yes

The writes are in ebt_snat, bond_handle_frame() and bond_do_alb_xmit(). The
reads are in many places. With 2b), the transmit side of macvlan and vxlan,
and flower still have them. macsec is one example of a driver that doesn't
expect such a short packet, its keys need real root.

1) needs no check, but each skb head gets 64 bytes larger (704 to 768 bytes
in skbuff_small_head). The largest MTU for XDP without frags gets smaller,
on veth from 3506 to 3442.

I can't measure cache misses, my VMs have no counters for them. The space
is one full cache line, so the fields behind it are on as many lines as
before. pktgen on user mode Linux shows no difference above the noise,
neither for 1) nor for 2a).

2a) was tested with about 30 kinds of virtual devices and 11 emulated NICs,
together with Xiang Mei's pending patch for dev_parse_header(). 1) and 2b)
were tested less, and nothing was tested on a real NIC.

I'd prefer 2a), because only that also stops the reads and the crash in
macsec. Is one comparison per packet in validate_xmit_skb() acceptable? If
not, would you rather have 1) or 2b)?

[1] https://lore.kernel.org/netdev/073eb51d-476a-4920-b9d9-e3a5380db082@lunn.ch/

Thanks,
Minjun
