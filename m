Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864877;
	b=KVFQGz2Bkrsj/Cbh++sYQbdICWA5l73rr+9zS3NkvUJYH+uNRoIThuNrPdgtnM/PL/D+
	 2ZjsAi6c8JPrJFNM+E0BHg1dQ8BLZnYnxTVyuJ0LA2cVGrHgCU6FckLW3swYU9LC9EVRj
	 6MMqOz38U+14+c1y4mijU8u8c+uS1N7FUG5G24RkFB7qRV7eXESqtrFvUq7mxhLdLPgda
	 dFp60p8zDa9EjoNW+7SORZNDw6322qTrF+3TNmuJdyvl0GYuI4rlOkZFCDbmJ1vG0aUru
	 OeFHrQ7dRtBJmmQYYxD3CaD3lMmxyU2KORx81TQQjg0kFWkr2f0kinzCQxyxdVn1j/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TG5GZdjFI3iqPeNp88P3P8RqIWscZWhumofEX+LNZM8=;
	b=TK5E7O99KrC+/D6OTeFoNE41JkjEZ7Vd54FVhmHcjctYiGXSV0ijkvwW181nnLHTKAd1
	 d6Dg/tv3GbCkZRgyyq36cex9nk0fL/XSHC5scFVb88HFUXzUS3ppTvszP0efSMDTXmyL6
	 aNoeM5XXVSvJi/n0/krU2Rr4w4LInYMbe/j8dc3YfjdMSYB6PgSI8DTmIarOzzLaKqDhg
	 bj/K6YiSTQti0V2cKcGJMWqeMdVDxV0ejLkzqO1QnRvDRLMFjEuny2yldwBj+YGkeqQ6c
	 zPqgKt6yY3GVD5pqbeM5x+d/Qc6qoLLA3nRcmsPgTElllw73hKc8CAQa3Z3gU2/wJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iB0945Ry;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D47606A31A
	for <bridge@lists.linux.dev>; Thu, 10 Dec 2026 01:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iB0945Ry
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so3016237c88.1
        for <bridge@lists.linux.dev>; Wed, 09 Dec 2026 17:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864876; x=1797469676; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5GZdjFI3iqPeNp88P3P8RqIWscZWhumofEX+LNZM8=;
        b=iB0945RybirER1zMJyb5+IKf3M3BKoXnR5pqABQav9KnZ7Dj+86uQC8r6BbqOqAlcD
         UBe8Wg4zjyaqbTe2TFic6j7DKGr9IKGZu+CvSN2fxdC4bXUjh9O2os6vgFBOGrh/qm9v
         pP1upXFteV3jmNasuZqiCG792C71xwBssyvbRxI4vnHASBcstKobuai+DWBoluDBCkpg
         PJQjRGRTG2CK9ZuMofjHctFXUiDxiq6heJXzkI4CstB1wRE3OeSO7yWgErJIFA/fcEGJ
         vIhNCB5nrH9a1AsRSdyO+DP9L2SwPnD6zQYfsj9DY9tdGNTk+7xRcLuyEhUcdrit4Wiq
         49wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864876; x=1797469676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TG5GZdjFI3iqPeNp88P3P8RqIWscZWhumofEX+LNZM8=;
        b=LyWpuZENhn/L/6G7Qj4UkMzg3ng+VbBD0w0zVyP4AUt57ZmDEO0RTDQ5Fzu7CVjXQU
         v4qI9m9PFlutBFqHmZqo/1fh6q4zw2Gih6BnxVW0d3qtaJd35PhUKSz3RmojaJYpJO/6
         CzpmuyYdgwwMfWZTBFaUdRUckNua+8uQhzojNMFRr8fDRbqoeQX5ViRodOLpcB/ILYLM
         rVAPYGjxje8Sj1YrHBpwTRug5oDyujLZ1o1Je0kqycW/wd2Nb9JZL+bdDzVEAzjZUA9/
         cJB5z+zN6hfhasmZvCbxFw23pI8fWq5qxojGGgxJQYoq90LjEWUxAhLHW9CU9Qp8fJC1
         n2xA==
X-Forwarded-Encrypted: i=1; AL+hErGSbpUDr6kYg3d9fwnWrQXEk4Yu+YHyHZd9KfrR/kT+p2azyZT7+z+/6hnzY6HIudfVOdCE6F0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8TU4SWJnlPS4PLCv8YmF7Duhgb8P1Zi0kUbnjny7jI0GdkIhKg
	uyHY/Vq1FHM3EJOZLIJP/kbI253KacCAt5cgnW8o8B4OESmNrPU+ZI5p
X-Gm-Gg: AZFdTZfh2zn0/nBxi3okj4MEcGbQMz8/dxPSJPMRLWI8fk95rtX1J33UDRzxw+UhgWF
	rGR4lr+qKgrs7DXdi8JZd+v3c6dTtsyZs75+soq603YFJlIECDsopYlwTvltcQ9AIsa8nW6/mWM
	Oh/MRuLTh7iXvGKu0BpXDup/y8Qgo92zvw2fCfmzFtNUWexiXI4WAxbxXigCNuB1SxLeOMSlZEg
	2ExBEx7VNFbhOuDleTuFWe87voVjTLiy9W2Vra0YtPM/AQ3DLfb0Nuiao0dL2kx52DNge94qJ5/
	7LkwLHBxq6gC9aIfYVMSwC2Lm0mOCIDD2OIfUmMJbc+Y/zCmKB3RB9OSKUf8JLJI0O1nGu34Qn2
	Cf4Ey6/RiNyk3Xg7q2drVR1b10IBF6pHYjBcfTCpUXCtu42kyXgfvp2zji5Cad7PcGFhqNHW8Aq
	fRNs7yC6H6XHOrKt6846ybS7x7EGvoea2iRxBLyFZyBAXa462rQnE+3ZjWjWkctdVuzkf07hMBj
	7d9jnSJJgjYck22j9Vk4J7Jr2IrPo8nfVRcC1126J7YxL1ubSoyZnfibGUiGqG/WI+QLmiPovK5
	f4X5npvnTkSpImhR0xDbw3FqcJIj2gIH5ZulWXg8wDT9lHONPq4YLP4kpD5Xonjwub21bcEVb7f
	I
X-Received: by 2002:a05:7022:e889:b0:1b5:56d8:d596 with SMTP id a92af1059eb24-1b5fe821be8mr4164061c88.12.1796864875595;
        Wed, 09 Dec 2026 17:07:55 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm11556695c88.12.2026.12.09.17.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:07:55 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Wed,  9 Dec 2026 17:07:53 -0800
Message-ID: <20261210010753.1595984-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179678566547.3148.6652381234081284837@kernel.org>
References: <20261205024943.3657727-1-koralilgun@gmail.com> <20261205024943.3657727-3-koralilgun@gmail.com> <179678566547.3148.6652381234081284837@kernel.org>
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

On Wed, Dec 09, 2026 at 03:07:45AM +0000, netdev-bot+sashiko@kernel.org wrote:
> When an offloaded ocelot LAG is added to a bridge,
> ocelot_netdevice_lag_changeupper() calls
> ocelot_netdevice_changeupper() for each lower. That function already
> returns notifier_from_errno(err), and the LAG path then wraps the
> result in notifier_from_errno() a second time:

Right, the error is lost. The same "if (err)" test also ends the loop
after the first lower port on success, because
ocelot_netdevice_changeupper() returns NOTIFY_OK. So only that port
joins the bridge, and the LAG gets one offload for two ports. v4 adds an
ocelot patch before this one that tests notifier_to_errno() of the
result; returning the value unchanged would keep the loop bug.

> Could the series also fix ocelot_netdevice_lag_changeupper() to
> return the value from ocelot_netdevice_changeupper() unchanged, ahead
> of this patch? And could the changelog's claim that drivers pass the
> error on be checked against the other callers, or reworded?

A read of the other callers of switchdev_bridge_port_offload() found
that, for a port that br_add_if() adds, each one passes the error on,
or names a device that is not a bridge port, so that the bridge ignores
the call (prestera for a LAG, icssg for each port). Where DSA drops an
error, in dsa_port_change_conduit() and for -EOPNOTSUPP in
dsa_user_changeupper(), it does not unoffload later. v4 names rocker and
ocelot as the two that did not pass the error on, and says this for the
others.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
