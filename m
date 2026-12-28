Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471333;
	b=fEz+eoysXU6s5u0UIoMnQMWuujPmqPy2OSlCPrBUZSOUxAMRlEhldHd5rNA0KmjZx7Qe
	 nv1CIjsRygzzsGWDHx7VghCA02IwVv3B0B1ZGrhV5hjSLHBiiI9Do3PpWsMlUSwg+Db+l
	 ZEeLpHxCYWjVoqBa8Egc3JnzFxd69OdRv3XAGULRgYwaAA+lCNU8pF0vttkEFS0nSGVdu
	 lxShh3DrP3Np001sAz+VdYjeQAt3bYpR48rzhoHpDNhCr/olHnpbyTX+o5LHKx7O+hTUl
	 GlBmcEu38bXWJISspPIpNhha5qbHhUG6Ctcdf0SvuX2D+FoaU2oo1GlzC7q3T2k0YYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
	b=EhS2lJMRmaLHq2WxLOiLx34SdBA7e/Vmi8YDr3VCtgBODQTWVrlkhiGclWa0mfo67gTe
	 AkEC/zGKCEJP0AahDjFAjaF39ZyFDSCtCvz/fZgt35L0bJZghmkK/l0m2kxW+yOeTIHJG
	 mWL0m6swNiPguB1e9bcH5DBbgoIc/zxSGscT7lv8UmRKyPpUYydYby5w0OCfzc1WEWse0
	 Ms8t0ccTU+owM34gQcDhwdcpKl4bDQZsoCkncENY7aPcltvGHAgqTZisTd3nZ4A2KjwTv
	 w7xBwBqLyZuQoixxSkM86GLafqqsfJLo4pMcVEzG+dj1qLWB9ed8b+9XpZYSJ5x58ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFeOn8M5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365F6606A682
	for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 15:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365F6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFeOn8M5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3267247a91.3
        for <bridge@lists.linux.dev>; Mon, 28 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471332; x=1799076132; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=ZFeOn8M5LZkQg+34t7jorLaSxr1Eral7igxeG+Sqay+hCXNyjFq2L848YzF/fyoj9q
         8+s4F0Z4TAgkpwX1fl7rlY2IVVqKKYsQZ6Dsod8VV7QJ//2rTqR+fZP1ZsXnpG8Cax8d
         zkajbcqe6G7iYT+EueWjT8wYN2SfsD1MUZIgnn1Es9GPnzlJg1IRND997ZoaIoiFdLUn
         npiDoOZjer3v1fNxh6I90H1/b0odMl5vlxblCKcX3EWH9pJvtfJzGAM36GolRxfT9pEv
         +E3dikRhVh0WRMKSwRb1+W5+RQqE1e2rkHTpi8nhUkvWrZOjSHuaTp3NSwzYi25/wqLZ
         c7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471332; x=1799076132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=dUqnHNKWp8IfgDrE6TWmdcXm7q+EAwazHmmyNF+r+n0mL3q7wGnEjHZwr2MLe+pLfs
         zt9CzwriLLLaSxAstztmlys57e3W7s2lLew7zPeE+o5RABlgV2fVgYMZqy8/zjQS4CaI
         QdiTnYeOy5PhkJHI9tmiexlo2yPneNi7c0eHmSolpaHOf8OKCaDAHYc/iQXyQB8Ufwo3
         va0gyxNYxBLTCN7LmiUKcYgnjW2tAilbczhZtTANp4SbSRqZfjH7/rlM4RlKuUiqn9n/
         kkEUVZczYjGUnuqn0MqsR+Ln6cN/Zk3e+ksuc4lecVnm7Lw0YWOEzJqCzvIyCmynR4Vk
         To2Q==
X-Forwarded-Encrypted: i=1; AL+hErFo5JNk4ND8Zd+85pvQqcYMXycR6Qh1x+2Kjy+T9fyzUnrleJbCPlaH7kSu0CIR6I8NWfcyVR0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEA1rp2lWtVs08ZrpYn3Zm7VVmEl92pOxHRiFYDWeb81GLKXgXM
	7jVHTSnowMrOGzqbi+2F+5LXnS6pTK/wUyvlwt2NT3xBDdVq3Knl87wk
X-Gm-Gg: AZFdTZeqDyqTfVIWWRYT8YIawdExpJu6ulGxqcOIUYFOa926OdUmmJ6LidEP1ye+hv1
	h9qPKS+QDQcDkNKBprtzvAlC/9e/ieFlD4bNzoapBSS+us9qpsWJLRnGUzRNPLHkmY9rdnaFX/u
	eF18Q+N/fehN2t8ZyMY51ftzl2pkJPXq/xCLZ5C4d9Zk5hePs8Bhv57LIyD5PIDo8OWPXoFWvBT
	dodSwWm1B3VJljJLn4UJfyC92pIDKgZxG2wfNpoY17H/V/M7dIBuUI9gYPGc5jKOVft0HfJHjtf
	EsUZJaxeyy1+2XX2R3+Tsl4IFupgdUn62ecD2A6bD3oj/1BOLKB5lpbflKMinEIpVYyrhfjIq15
	5nLyyNseUyROvM1P/QfOn5VcIA20fzonBSTlPUCcRteEvncIdkIO+dq6iyBVpABmjBQLRuLaQzV
	SzqM6YplayQ4gSQjsMbDbmGsLlUS4aT5/I/Amx5QF2DlFHzY3nsFOO+xqroFzV9gXEzEBpkgT94
	bv3X1YjQsY4BS0xRiXQgrJnTjGbQTiJOxioX1nV++gqiYDHaO1TmVphtIVSKQuH7xC6GGhiAnEI
	ZKvUhuXaZhYLLpsbXQ2CwQrCAdsrKWZizcJ3OJ2Y30wsvQjNBae1XPcKcSS+RhEb
X-Received: by 2002:a17:90a:1c0f:b0:3bc:54f7:44c4 with SMTP id 98e67ed59e1d1-3bc54f746a6mr4315583a91.55.1798471332475;
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm24309856a91.2.2026.12.28.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Tue, 29 Dec 2026 00:21:57 +0900
Message-ID: <20261228152157.1672-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
References: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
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

On 12/28/26 Nikolay Aleksandrov wrote:
> I'd fix this in a more central place for everyone instead of sprinkling
> these checks all over.

Agreed. I tried three places on net main, with the reproducers for the
bridge and for bond_handle_frame(), which has the same problem. All three
fix both:

1. act_mirred drops a packet without an Ethernet header instead of passing
   it to the ingress of an Ethernet device, like bpf_redirect() does. But
   redirecting from an L3 tunnel to the ingress of, for example, a dummy
   device works today if the packet just goes to the IP stack. This breaks
   it.

2. __netif_receive_skb_core() drops it before calling the rx_handler of an
   Ethernet device. The setup above still works, but not when the dummy
   device has a macvlan on top. And the check is in the receive path of
   everyone.

3. act_mirred adds an empty Ethernet header (zero addresses and
   skb->protocol) in this case. Both setups keep working, and the bridge
   drops the packet because of the zero source address.

I would send 3 as a patch for act_mirred, in place of this one, and remove
the bond_handle_frame() part from my bonding patch. If you or Jamal prefer
1 or 2, I can send that instead.

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
