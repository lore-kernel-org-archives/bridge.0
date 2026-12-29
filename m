Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583007;
	b=2faYQlg4cS6xAsOcHNDJG4vS+YT7AgYlSFzEhLju2C6Jiop+ZAiG5XECH0y9sio8+HJW
	 lcwQR4mfHJ5kNcaL4W6NKrqe2Ys9Jad8LwGu7l073fBJYoIjFKt0BBFgMb29YEs4ySy56
	 nCK8lNe2RRMUGGjUW/aD3ZkbGxi3ZNKZltlfxefC4DdhzdATIfLd7yDu23/rDjz/7PESh
	 P4Dmpoji/RtJ/aDOqLMODCoijmgnEbiwjaXsx1I7nnFRZZu8cjr2KY+nT8wx6wfP2+Xsl
	 GdVgzEJSRP+SG24GK4WITytDRFR7uUejD4QxYQKvIOeXBRLUJLK6tb6QpKxiPfRtnsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
	b=tIwCGFhcKcf9WFTKXEvQ1HkMhRhTNN4B8QbGxDHi4sq4EhgOL9HuisiGISWJIa16oSYO
	 faT0ygJOr2+QxcdHphHCrAtutl+9P1biiYhzn20f0QAOdlK19xCpgbnEpx254m6RnIFhA
	 O/qvF23ywc1Uuk9YJvBcqoBzPqEpwFOmqQQRBbS79w1LAH6WoMowevMBmegtA3bslv1tZ
	 c659lCKrYXBTnkhrS6s11Uf3ii1kMeEc6ZubrTLJKuKRjZvXWvaEoT9gRx+Tti5DRzYFK
	 E1RLDdo5zjkNb5m+KaU1o9uhRupORZDaOjJGcvgj/yreWtuAP3QauhBG1Rwndrxdnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3YwPWuL;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DAC606A335
	for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 22:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DAC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3YwPWuL
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3684732a12.1
        for <bridge@lists.linux.dev>; Tue, 29 Dec 2026 14:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583005; x=1799187805; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
        b=H3YwPWuLAw7x998LmJ04WP6aLys4Wl+jxFvIxXkxPYzjfXTJ/NkC/x/3+QrS2y7hnj
         2AxtdKWKz45Vttb1EgJnZQ0ztTe6+OEgjz6/3FgJ5q9/3AEruf2d3SVw1EtCPOFE+nWY
         uIePorQKzmrLmuuhbCttbB5QhYUnhaibPrmt8CfFpiVdlgORYxhnrk197xq8mUQj2bOe
         Q5M4yaz5vgyEZOMM9qClMqNWj2zP6/Hq5E45hQbSboXQb1WmnXbP5p9bTzbYYZ5ZsHWC
         UFrzW/yHKH6885RZzWGrDJEUURi/GFXYgRIH0zAbbannZ5AznCOjHYoHuAkZ9XT8Ptez
         xe6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583005; x=1799187805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
        b=eSOe2jvSFn21Yz8pmQ0vmuoZTOLxXiL19iJxqbn4UhFQ4nk3+rOQNU0CTKjGqL0V3U
         04I1lr8fT4E5rRE2sLZST6lTtNM4a7rLzOmsPL3vME4Rrjz0a/36WgljI39UC5G4DuZE
         qgBaI/Q4yCCLGupA5rBpA6TAOmCtzQPtj+M8RJfund4CWxxXYCNRyScCwZWZe5NKFlt2
         bwqdRzk2711jIo5XyZ0a4/DDuSyiqLcd6S6qVrwlVN7tl4OoO7k2SJdmQoqbdxKvHMPx
         EC2Cdxihx/PNbFIa61zWLr5/lm1w4cDpS3e2CcJElgZi2UglqNoEjj0wfGstE5oenwI1
         88/A==
X-Forwarded-Encrypted: i=1; AL+hErHqNLKXxnTLWDupWAlajf8g9zN+dTKGCoPKJrvS6uKOBWI5PIRtwgihMH4CEoJlp5tHppVby2g=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMG6tDN+LRVwf+I+btQp7Jgvau111NwVOJz68uA6jlJYBAfIew
	TRgV50bPwQqmDvR9+tmKCsyPuRL3RhFrP1sEGx50tUDhIraS9EO+XLjlpm9YqQ==
X-Gm-Gg: AZFdTZezQav2YIcHSwZ2JaiCxOVML7bM+I/56/+fTqZlVj/V9wlx2mKtMiFII3U7nZG
	udGfp4aKQ+OopHLVsgqbAbwkpIwquL75DNZjQDP1CWujUV2J8Z2SQW4j6fg2am2RCnJge0p3J1I
	YsKM5w8yQsLdqrArh2Q91lyx8zA/xiVbdo2AFNGzj6sVI/r/Am4xV7apVQvgEUy5w8/FIIs/DfS
	YZz+U4FqYDS6bwNFAf5hALNb2ddrlJUFgrBuZRa4/WXhZkTqCwzGopjrpDWskSRQdhEVFHLdn26
	WhCVQs36bAHinkvppIXyAA0cZgSgK9L9Zq+dQePJwBEqW+6XwKrbUL5ZLC60UmWEwjVSTnKsewj
	26ea7elgVcEFyKZzUNY3NttJ9qxmVm+YnjEgpQV2u57FdXP0CD29QEu06uhKWWwwL86N+DzywKT
	qj08rzhg2iMUSj5uzd3nxRCOmLq0Rh5AMuFBPpvjALSRRiuvQ5s657r2f0Tn6FO9ICLyWZDFoHE
	25z0kSdME0jHbPkN+djyVxOMjBxltcYZPIU7QqRaQDeWjn36kgaaoG1+go1qbyamXIlTseTdE4T
	qvlyOgWn27XUF8uRxF56yGUMCjCk72l0K5Iz3XQxJWFseDO9mN8pBeQh51iHI747
X-Received: by 2002:a17:90b:2f07:b0:3bc:95d5:61a4 with SMTP id 98e67ed59e1d1-3bc95d56551mr5204274a91.48.1798583005310;
        Tue, 29 Dec 2026 14:23:25 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm51441712a91.17.2026.12.29.14.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:23:24 -0800 (PST)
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
Date: Wed, 30 Dec 2026 07:23:17 +0900
Message-ID: <20261229222317.472-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
References: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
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

On Tue, Dec 29, 2026 at 10:21:20PM +0100, Andrew Lunn wrote:
> A one time check in the control
> path vs a hot path check for every packet.

I tried it, as a test only: when a filter is added, compare the device types,
follow pop_eth and push_eth, and allow ifb. It is cheap and stops the simple
setups.

It can't be the only fix, because the bug is not only in one place and
act_mirred is only one way to it. The same packet breaks the bridge
(ebt_snat), bonding on receive and on transmit, and macsec on transmit. As an
unprivileged user in a new user and network namespace:

                                                      with the check
 mirred from a tunnel to a bridge port or a bond      rejected
 pop_eth on the bridge port or on the bond itself     rejected
 nft fwd from a tunnel to a bond (no act_mirred)      still crashes
 mirred to a bridge port, filter in a shared block    still crashes
 mirred to ifb, and from there to a bridge port       still crashes

nft fwd reads the target from a register, so it is not known when the rule is
added. A shared block has no device yet when the filter is added. With 2a)
none of these crash.

> Are the use cases you quote valid?

ifb: I think so. The packet only goes through its qdisc, and then back to the
device it came from. sqm-scripts, which OpenWrt uses, does this [1], for
example on pppoe-wan.

dummy: no, that was a bad example. tc-mirred(8) mirrors to a dummy to look at
the packets with tcpdump, but from an Ethernet device, and the check allows
that. I don't know a real use for what I tested.

> How does the ifb driver differentiate between a frame with an ethernet
> header and without an ethernet?

It doesn't, it never looks at the header. There is also no generic test for
devices that take both. dev_is_mac_header_xmit() is the closest, but it goes
by dev->type, and ifb is Ethernet there. My test compares the link kind with
"ifb", a real check would need a new flag.

One correction to my last mail: 2a) also needs the length check in sch_teql.
It sends to its slaves without validate_xmit_skb(), so a bond as slave still
writes behind the packet. That setup needs real root. With the check it stops.

Should I look further into the one time check, as an addition to 2a)?

[1] https://github.com/tohojo/sqm-scripts/blob/main/src/simple.qos

Thanks,
Minjun
