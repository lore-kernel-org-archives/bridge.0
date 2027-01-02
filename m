Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884012;
	b=zLooGTuOCIl8UmnerTUE0j50zGG5iHtjdhpRncFyFsNDDvyVutstqypPBDFv/aG/qMy4
	 tokkf/cSPRwMOKUOAlHGB0UQ1xbr5i2YEvgINtfQpDGy7hfwKchsYEIDxwi5mzp9iCoIm
	 xJG5nvDCc3+lUVScbi0zqoYxz+5U3I6f6Ws5GioUkqEJ4ESQw/OfpqhoJqcqJ4EEc6yd2
	 4Gclapt+l+0iit5BC1pVYHJ3yCFzefatgJ0Cg/VgY0/OMGUWpfPZD6VJ223QbMyy7groX
	 d9l2MyehUZuY4VJXt2k33zlgH7ys5dOHq9q6zKgFUP8C7pIJbfjQpk5SHh8mO4ipcCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
	b=g68zzlnaOV9bSOJhwUCJDP0G+llca4e9GOsWI5RAHBWIrAyUxSCkc7G/f+fsPBsoRBFl
	 NVq8Ags5PQ/uwXVe6yuzu7qeuuYSIATprKhO1UceheezWE1Q7E8zvi/nHoPVimiql09C1
	 mxBnawnTu3o90b58wJlvh7ybtx7l3hR+sCGmJtMZdJMxUl2B3omY+3HusV1YY1GJuw20U
	 x2VOoTSDXKJ8Nt1toRmRtM5Ccdc8ohPB+JZZvXrnKaVyRENhJncTqPl2NwmmhBOyZGx6E
	 sG38vPfZ0x0iAMofUIgPGSTkl+HqfijM+TQIhN5K7z5ZdvUZIN/8iHN/JPBJQOodC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTDHGPkY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F85606A68A
	for <bridge@lists.linux.dev>; Sat,  2 Jan 2027 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F85606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTDHGPkY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso60726255e9.3
        for <bridge@lists.linux.dev>; Sat, 02 Jan 2027 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884010; x=1799488810; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=OTDHGPkY0kwlh+JrAkQkWT2hSB/J/YzrX9ymFB3EfCkSxdTx4rZQAfiLMta5+WY4+z
         Ock8nqPg/aEiMTr9O1dPbrK2jZgCv9C6IDhjAN/SjZB1dIIOZo6xFL4TX4oU3M8xpmkV
         CV/3ms4PbAs9qV9m/FgsDSmyU4qagXAIdYUTV20cRERnhkzu1v4NuZCD3rEyq7yrNqZ4
         +2T3HtvRTZK0PLj9Ixj7elBlAn0UfesK6V+g7/WQOsXq5bsJjbOxIhy7WZNinwoVh51u
         WGmkfjxYadXvb+gPvGd1kPOFHuoWOgypjLe4S7maTtvcyBC1vCxC4PLjqqa2jeZ8wvUN
         FSLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884010; x=1799488810;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=fKNsNW84b6S/P5nsR1YyDgjHBcRKr+boc+WuJ8VnetZjiJGfJHMZFl65nPe0CqrBGP
         u3kCng6gRgLB06d4I+fwLwQ8yZZaQAz5sTgzc2yH/KbMeEc++AnnwFS1mn6LD++SlvPb
         7MopqrTc6GWzdBl8dkX2YqY5/GWriW71j24XvJmUzp6BxSEm+bFlWBQbQrAW45bmQ9Ft
         JVObqU5hFPH60agIAjDHiS3SMn2vUU6VXV9dLZNdvxDS4CqX4j9kXzNw9qAocfkeOswz
         B/nh2V/UTSvURVHom1KLGIwG1t8+9QtrYgZOO7PoOhDknCFPZaH08TeQtvSYOCI9zXwD
         WZXg==
X-Forwarded-Encrypted: i=1; AL+hErF5buaFdjFxI1FTJTijaYkfjN5ULPsJSyBWRDuiVIDR+JTjAtu8onUxrjuw8toyzLAMYGvaHFI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFydSvDDT+9kz3hvYdkAOMcXu7UtjreTGIMGYJsgpcfrOX38MDk
	tWDOZEgkPit1gEeCeQUncBwFxzCs4pccMIAuHHQ7jQ5knNrhlcfHxosL
X-Gm-Gg: AZFdTZch0yas3PuWS7pUA0awp9pTp7TJb+GhtHk70rrAVWpyGKLv1U4/P/1rO1yiXUI
	1ojL8DmcpB1gizjPvIooDyKsUbOIGQ7DX7sUNa4uN9AAsBPLxULLjJ8fS/NJnBNPaR83E+7MVmz
	Ha1Lw7tEexbqBgv3dBrvbGGX9tMplHXp2l7ZwcTbFBQR0oTDZRBw3SLYQL9U5S1zjMjTtlOkRSQ
	3AjGBV38F/8BCqq6cRjeq2X12yr8z3QU7PMW6GQU1KA+iuxQ+KPOkWtgbLTA4SrBTN4V1B4F1q5
	gJxfkM3WSvFVJm/bA2f+jtMYYiWgbQZ5lxdvVK+KJSxzh1GJ5f4B/ociVmBx/h2gQtixi8n2EhX
	EZfnd6nG9ergNByzhQPHVwsXU6pwop4UnO3Cc7ZnhGU6Kmwgz4sXLDlwvotZ3CuL330XpjrUX58
	Q9Njh8b+BI7dL7ww0pXYzSxiGwLPaY1th872S/WUkb/nkedrsAkl5cB8KbYXi941bMI75skUC9x
	8iNmCRoHjWAxO8spj3oeu8vqAeZZ++WZWQG1xD+tR8vg4iY206hSzs2QAKLs19ZvS+VjNO96i+y
	VwuUU1SUQJsMRD6bUjBs/3OJVFkSlp93n4q7KEdXS2qm0weAnAbpAwrMzXyXkC9UTMyYXbmod5a
	iuF1FdxNLLnCDTN5NuuDV4At4GUWnYa2sOViKOM5U+s2ZjLfNJbXSWFOX2uY/rSkzPwGhOgeZ9p
	utnpgvaOhQqiaq8uJQrp3TTe/cZlqgy9z/Pp+NKvddteQaLcAp/QV+saqUuA6Jwfvx8FuYfJlwx
	7K5e9+K/Pk=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr597661035e9.19.1798884009690;
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm738673645e9.0.2027.01.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf-next v12 2/3] netfilter: flowtable: tear down direct xmit flows when the fdb
 entry moves
In-Reply-To: <20261219112730.2589380-3-julius@bairaktaris.de>
References:
 <20261219112730.2589380-1-julius@bairaktaris.de> <20261219112730.2589380-3-julius@bairaktaris.de>
Date: Sat, 02 Jan 2027 10:00:06 -0000
Message-ID: <179888400620.1755449.10832139705729911704@gmail.com>
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list

On Sat, Dec 19, 2026, Julius Bairaktaris wrote:
> A direct xmit flow that reaches a bridge port keeps sending to that port
> when the host moves to another port of the bridge, and packets from the
> other side keep the flow from timing out.

I ran into this on a WE826-T2 router (MT7620) and tested the series
there, with the software flowtable and with hardware offload.

The kernel is 52ea7895c537 (mainline, 7.5 merge window), not the nf-next
base you used. On top of it are out-of-tree MT7620 Ethernet, switch and
PPE drivers, a few debug prints in nf_flow_table, Pablo's v15 3/4 and
this series. I had to merge the context of v15 3/4 in
nf_flow_queue_xmit4() and nf_flow_queue_xmit6() by hand.

Setup: lan1 and lan2 in one bridge without VLANs, the router address on
the bridge, a flowtable on lan1, lan2 and the WAN port. A station sends
and receives a routed IPv4 UDP flow, 100 packets per second each way.
It leaves lan1, appears on lan2 with the same MAC and IP address, and
goes on with the same ports for 40 seconds. lan1 keeps its link.

Packets from the WAN side that the station gets on lan2 in these 40
seconds, out of about 4000 sent, the same in both runs of each case:

                        without         with
  hardware offload      0               4000
  software flowtable    0               4000
  no flowtable          4000            4001

"without" is the same tree without v15 3/4 and without this series.

With hardware offload the PPE entry towards the station points to lan1
before the move and to lan2 four seconds after the station is back. The
entry for lan1 is gone by then.

I cannot say how fast the flow is torn down. My setup needs 2.3 to 3.2
seconds to move the station, and the traffic was already back when it
sent its first UDP packet from lan2.

kmemleak found nothing. The log has two warnings, in
mtk_flow_offload_replace() and at kernel/softirq.c:453. I saw both on
this board before I applied the series.

Not tested: IPv6, TCP and NAT during the move, VLANs, two bridges, a
port that stops forwarding (patch 1 was applied, but nothing here
exercises it), and the selftest from patch 3.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7620, software and PPE flowtable, IPv4 UDP
