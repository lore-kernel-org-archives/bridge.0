Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585708;
	b=f3aibApmGnZM0oXgEfm/d2sUkJgfy3jkH1Z1uhoQguwoqk5AyWTrH3Rf9N79Ov8OoHmc
	 EU8eL1Zs7BnyTHcp+sSprH0flO6YGVDdCkLQacUo2NPg+g181/b9wMZt6dIDeGAlVM/j5
	 voceNdozsiCjtbwI7U3IrmwYnQKe0vao1TFYufAcmN8nR4Q9L+O+cabPRUkc2g/SkcvII
	 87eAyfuZGVVCn5x1LYsvszULDZQAofl1mhfCGUu26h0zLrn9bpuSRJfcYlDTN5MZSXR0R
	 mYbwXHkBAVs7Oc0HlcOrQ7qkoPhQ7TKUhIb05YDGb6w/e43uux86ewe3VQuC7lcI0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NkKY70tBdl7sLaQC7jp3ABmhTHpfvqTwV201aqBhSMo=;
	b=U5Jft8tRNKJpXV+ChOuByHLBF/5vXFHVPOkA4IIwwZhJ/FvfaT1TtX6+SbpPOmIahj2X
	 oZwJ9oMGqsykPNWuZqb724X3aFe5qLu89iFd+oKPlbgrJNH/oDl3u2G1CUQCbaGcEcTNc
	 iXY/N8rDD/BWm9+RzU16aJls+40OQgNJ/BV73FvicbFoz3Vu7mutY/GK8caH5YB8CKzGP
	 qLZGfNknpdfvFCoFDFFjNYx5rZOo0E6w2MXSXJQCDlzml38NeStaTR8c1BFTaOLuhymTa
	 DbYb9UuS58XX6bepG0GFiF9+OYwi2e2QWP3v2A/CDH0bTUfKVtR8e7DLRMlidh1EujQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mJR3ZFz+;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF06D606A33B
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 09:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF06D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mJR3ZFz+
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2010726a12.3
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 01:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797585706; x=1798190506; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NkKY70tBdl7sLaQC7jp3ABmhTHpfvqTwV201aqBhSMo=;
        b=mJR3ZFz+01akGCzya47rqCuiT1uCvmfBR7edPBJ+7hwzPq1/CNCOOGaYQgqq+wFLRe
         MOvsFi2JMV2bGdIzCGFKqdgkK0MOJ4hltTVEmUInIN1bWqb8kswwca02se8GbCwNj74Q
         qyUbpiULWeQd+9OkQesjNAa9X3Hnl+4iJ9SKo6ZvP9nuCSFG40DkqO9VOfrD758OGUPH
         4MPGBm7T0Lyhk/sDyffT1LCJF2REkY7miSConskdLFj1ltluiFXSV0oa5OAUuZZd/4yB
         7dcEPOTlvbLHwxs/8KCzkXC5QPaStONKhBfl5HefdTIxF3DpfJm29SkRYyL3rMWJ5wD7
         uWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585706; x=1798190506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkKY70tBdl7sLaQC7jp3ABmhTHpfvqTwV201aqBhSMo=;
        b=VHYoklT0QXvBSFH5yHXix5+np5buhiuAOJhxnNfH4VZvj+mdFLcjx/Yx/sHuE9NRoa
         MykEDserd+IRNC1cq4zTPWB6Pw7i3CngUayoUJecWhPG4VTgpq2zSlj6kAUUxnF6donL
         a7+qei1sIUT6lb1+j8XhLaZXGk5N5pIdyqbrEaC1WfwbV5R1F67HU9sKbI+4W+VND3VY
         oDMzgQT3KkGWKDbXR3rI1VCrd3LOA8gEWywxjsg+2bpk08Ug/vPjPRuWbIqpziReX+HD
         m65Api2gumCNR3/qyNQIZFhCVnIfkZ44/j1FyCRAMUFZSv3hwYmuGTyzaFg4Uewp+qLs
         GKeQ==
X-Forwarded-Encrypted: i=1; AL+hErEkQKNjSvEML3SPkn7iNXsMzg/ND4R22h7V1kZ5DlQG9StohV/HvfsT1sd5ywdsoZUIGW9RAzw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHeUPP+sijUrYIoQATN6sK0/5Z9Vocf0BiabywYbSnj0qJnuRXO
	ErFTlw5arJwXorIT3sId0x7+9kTkY442iS/r6RE6JHdqKSmQlosOBlyLQbl0ax8EBw==
X-Gm-Gg: AZFdTZcKoSPo7erNU1r91z2VYLwHEKWdqYcR3cUaBuqQWzAoU5uRiiXDFU+a/1Zgg/W
	fCZxQ1jJgvtlLNZJT9033bMpMxmE5DE+hM2kxpz+yigghpKvUwsH96DQVQOB5A8jbevhlKVlHbu
	c8saC8LmLZjM0FAirnkyg2xvXF78s2iELzHzhs/wrXhd51MrZIetySsrwi6ArMyN+GciJgIFE8s
	arUIiuqngJifJLAOnUSRNqSsYmrtCcDuOKxMC9UWudDkxizfoxEomigbOU3kqbzIykS8EKDWpfb
	lmLXud5Xv49nwvzqhAQJG0nef7gqFf8a0gjvsoW8GBPsny8m4VTOvy3KOaCNlrS3tL+l8CT/A5a
	tCQXM8d1KsNgNmFDf98wEdAWtNB9NjXwrJQJzzR8ljifgR+PltBzrEzv9qt+gx/Jjb1Ok+upGwG
	hcqLmhocGuVoNc+33D5r/UdvOP4XrBC1tctbX1wEj4lxh4pvHxkKJuODtR5SUYC4KcfsUb5aNfk
	eiitS2rTLxO2dv6jzPHJY4Nf6JDPx/dkSB7L/C2W0c2EmH8lIOiPODPxX1hD9s99MmQzxANtEdz
	pTtY0CRRKya54QDcpEzRUDriIKUOT2wP988yRing2gTEzHrNlZfWZlVXP1nhab4yM+L79yCDRJA
	UsgJ0WYXtyGzSsaLkgmvtbzG9UsSK6PlZa3EXfoQOPZf+3Xk+UgnUumKq8hMHrmrG7tyNS8KNlB
	Dta/7ynFZHPmHcuWDxzNG9tmKlXP4Jc8hOQFsUCCnTnFrmfoEKdD4kXCL4E5r3EcI7phiWJWiMV
	QivQrLpePu4jbEAtOpE8Nm8Sj+jfoDXMT9074CjwRX4pDOXIRPpod665J6R4hBeryLIrYLfm5mv
	26nR5svxbPWtwQiCsnqWYjoMha+bt6ehS9xTVuiRLjHBXCJXvVIc0uT9+PIKwRqg
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id 4fb4d7f45d1cf-6cb340f682amr2906368a12.8.1797585706224;
        Fri, 18 Dec 2026 01:21:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3082911a12.1.2026.12.18.01.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev-bot+sashiko@kernel.org,
	andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	razor@blackwall.org,
	idosch@nvidia.com,
	alvin.sipraga@analog.com,
	f.fainelli@gmail.com,
	tobias@waldekranz.com,
	linusw@kernel.org,
	paweldembicki@gmail.com
Subject: Re: [PATCH net v4 3/3] net: dsa: forward a marked frame only while its port is in a bridge
Date: Fri, 18 Dec 2026 10:21:46 +0100
Message-ID: <20261218092146.1668877-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.1cd99436bd20c@google.com>
References: <20261206092438.95580-4-julius@bairaktaris.de> <179686241175.3148.9713262205629675693@kernel.org> <willemb.1cd99436bd20c@google.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 21:37:25 -0500, Willem de Bruijn wrote:
> > The single copy then goes only to the port the bridge picked. Would the
> > other ports of the bridge stop getting the host's broadcast, multicast
> > and unknown unicast frames, such as ARP requests and IPv6 ND?

Yes. In QEMU, with dsa_loop given the dsa tagger and TX forwarding
offload without bridge numbers, 20 broadcasts from a bridge with two
dsa_loop ports went out as FROM_CPU to one of the ports with v4, and as
FORWARD for device 0 on net-next, in 3 boots each.

> > This patch carries Fixes: tags and is likely to be backported. Could the
> > companion change be part of the same series? It would grant TX forwarding
> > offload only when bridge.num != 0, either in mv88e6xxx_port_bridge_join()
> > or in dsa_port_bridge_join().
>
> Please respond to this Sashiko finding.

v5 adds it as patch 3, in dsa_port_bridge_join(), so it holds for every
driver: DSA grants TX forwarding offload only for a bridge that has a
number, as it did until commit 857fdd74fb38 ("net: dsa: eliminate
dsa_switch_ops :: port_bridge_tx_fwd_{,un}offload"). The bridge then
sends one unmarked copy per port, and in the same setup each port gets
all 20 broadcasts as FROM_CPU. The series now goes to net-next, with
the commits the bugs go back to named in the messages instead of Fixes
tags.

v5: https://lore.kernel.org/all/20261218091219.1546567-1-julius@bairaktaris.de/

pw-bot: cr

Julius
