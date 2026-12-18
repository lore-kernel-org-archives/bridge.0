Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594234;
	b=ujcrapF6NpJc02e2ymdGkAs0i+wmWR4c6XvGbSvAompPpRSkQES6iLLfoLKuIIfUVteN
	 P8rI9LBXGkjISRPvL/P60Nyc3vhKU2DhxajxoPGJ1DVPillY0Jbzt+MHICb0OjjASKH7/
	 U3VQzehGAEd97lT4l5ddwzf48FFc1CGppSgHS20Wp1grZJ0KxBryEIis4ZHxjjCNZ8j+Y
	 NwOTKN11K9DIxm1xDCrfeKPmD/PB8RP4eIfucvxu1Z3VjWuM5GnYjMhZTmvmkIjQWMTFe
	 tUEJuEX6KdWeGDYHRN/Qqio85ArcrWlc3s9BDhc81llw1Od0xnd1dRGnV1Ja8sSKrZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q60hCplqAps/G+bcu11lRl8kRuStOWPrGVqVq0xu24w=;
	b=MjmnsRM3Ca+Tm0CxvXSZOpu9dqwJbUqIhUG6lrIMhPoweTqdXSpfAnxz3JBnL2HNw/8z
	 5ER+BZsjzGviGbzzw2eNiXipKOYX58FRU4xPR19aDcK4EtXCDn9QgwxZ85nDeJkMCqJZ+
	 +WbRlG7hsnJ2LO668SmCMOtaQJt+dOGZnJVRNE/jCl7uvuj717szpjopDn5842gnXboKk
	 lbmqHpxEz9Qwk4z9fi9Tsfnj3aQYpzDCTbMUjTOYkhSI5uQH4OLqx/nEOvONQjJ5EH8WQ
	 M7n2tEylnav1WjuBGJTiltcxHyCt3E8NIP4rhlk7N9e2bjP+/J8WZfKgJK5llgEVZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="tjjCMi/t";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C37606A33D
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 11:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C37606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tjjCMi/t
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so785777a12.1
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 03:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594233; x=1798199033; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q60hCplqAps/G+bcu11lRl8kRuStOWPrGVqVq0xu24w=;
        b=tjjCMi/th8PdSZLP0S0356gH3jXabxI4FANX0D6SJv79MWJpLRw6MRwAA6m3CURTgo
         jtiCvFPA/8+EZcpU6bhQtvgIpStEP2y/hPXvlBsGdUvVgm4pv3KC2XjmpfcjI3L0YaZK
         AcqOaSpmkdWAQeHuPPRdJPjwITRapeY67CJgfA1uqszykSqngBkzEIlm2c7sxb+DORdR
         7afeJaDah8twdHuizuAmPZbR/52TKwAa3zb1yXdjPDRrpRJ8fbwUWbK32lezSuXc3B95
         VL+TxpUdU4mu79Roh/e2eLpV59MSJGaaIoIXNqxyVB8gyjBxM/fdZUnzvWK/hiOQTRR8
         ieGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594233; x=1798199033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q60hCplqAps/G+bcu11lRl8kRuStOWPrGVqVq0xu24w=;
        b=rGixtg6UOCq7KwGMujptQ8iCK6nTqovsCXVljBEg17nQD8i2n1IBW2d7rxdiNv0Vj3
         vTmdktF9FDaPgI7nr0qNrArjlU832JBCRZZCsAi+9oRtOvWmz+WCOOsaYImoWkLNuXPX
         5gcYqntrlbP1vHJf0cnh+yNfhkRz0FHq4g9fPbYZv0UpM4+ftGlDGgGuNUHniJwlnH+T
         ym4V2LyWvGZ19jwFDK/U/HZHxVTDxch0mPylied1TyeLMFgHBFAw4XO0LDONg+EtBQym
         IDBb2qKYjj3dHGrq2Rlm75KnCbho7UUO7MbA0PsNSL2KQfoQNlFouFCUnp3Ydfq0UNF3
         g0Ww==
X-Forwarded-Encrypted: i=1; AL+hErGq6AM2SYLMjpn6V+nnVoORMMkP3sVytEdaRNsCx9hpfYxBbae3LxOkiEPLC1bBGa1suJMnBb4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGUpl6cEcEX0UPHSLRBg36uDvCXYhQ/vAyBUl7xz70KvpdMW6ve
	XSWjzPMZoiGvjeM/lFe3CAPzTcVRJv6zKz7gJTtrEXFqy73mMHput1bHbvycuX66Dw==
X-Gm-Gg: AZFdTZe4BMb68Lx/weEMIgJcfNfT4UdRyZvfPk2sGpQjUSIlicF3VWB+Pdr+6AVsI3X
	PCK3ohhX5P1UYNV2zFcaZQ18S0SNqZVBK0BypRXH002aIsI4IMQ3oYgsuXQGdmfVXkBgihPrUAu
	hjIErL/HQ9OvA7cMUOD+VZRttYIKnSG9/0Irq1CNXCZVYEi5UNqf0vgtmbKqQa4XGVJyV88pWk5
	/x8d7ootnnOT6bmvZx/pAutfrtAtlZDW4e5UjKVyTpZVSfG76mrtlKJv3skgDn08Iuj+niyaN5V
	8xBjXUBOuDmzFi2Mj+5cKRr1YfNAOn0Zdizi9V7wC1RS+RcFIuqr2S6oiLncXNLYv00jWw842av
	0Y2ynX7xM17C3OqvKcFc7n3UezbRQpJg1XRza7wWYXJNBK7xbo0bdNjaEYlZfz81xAqorfhPMrk
	qdccOUmq/5Q219oUwemYAAIKEvn3F2F21u2BYKe+7Y0bod8FqOHifm+dg7ty7KPUjRKmwacgKRp
	0IyrUAK+i15VLqG3N86wpVitHnt91+WwIZ37StjB7vRB+SxUfhXRsoMxkcaNg/TBlz6PFYNr0Z3
	DR7+NLCnPozcuQ42/4TqilgumOFKaNh6bqZb0c52KQwIVvo/SO20op85T04CJJVTQxidzvdEbOe
	NrGz3OasTiKhSp455IgQb8qLXBsvM/pXtXcY1QOyFYo/k/kVxINs5I+wLCaeCgLuq5XNc9P3Xe/
	G38+1YTGNik7i77YjzO0xMPaKP7REJLvxpVtYSxwOH701nJVxGPG4YhpSsCCRJFY5mbxh5CbTYh
	BtUbbYMsJ7B9Zn9tQnxkL/b8DFGJHOtJD8kqvVTHK2DRTesA0VwMeUUb1kDWOzYPEGM2MiuIMr3
	J2M2QfElEIrSsPq/KplsbmLNpIhcQfBRXRc=
X-Received: by 2002:a05:6402:150e:b0:6bb:1f5f:fe2b with SMTP id 4fb4d7f45d1cf-6ca8fcfb12cmr3256034a12.2.1797594232483;
        Fri, 18 Dec 2026 03:43:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3878598a12.4.2026.12.18.03.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:43:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: razor@blackwall.org,
	idosch@nvidia.com
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	olteanv@gmail.com,
	andrew@lunn.ch,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: net: bridge: offload state of fdb entries, a proposal
Date: Fri, 18 Dec 2026 12:43:51 +0100
Message-ID: <20261218114351.1183960-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Hi Nikolay, Ido,

You asked for the offload state of fdb entries to be redesigned before
any more spot fixes [1]. Here is a proposal, before code.

What goes wrong today, all on net-next d3b2e59b37b1:

- br_fdb_offloaded_set() finds the entry by address and VID only and
  flips BR_FDB_OFFLOADED for any port's report, so a late report from a
  driver whose port the entry has left sets or clears the flag of an
  entry another port now holds.
- Nothing clears the flag when the entry stops being notified to
  switchdev: a roam in __fdb_update() to a port whose driver does not
  offload it, "bridge fdb replace ... master dynamic" or NTF_USE, and
  "bridge fdb replace" onto another port (fdb_update_dst()). The entry
  keeps showing "offload" and matches "bridge fdb flush ... offloaded".
- In the last two cases no SWITCHDEV_FDB_DEL_TO_DEVICE goes to the old
  port either, and br_fdb_external_learn_del() deletes an entry without
  notifying switchdev, so the other drivers in the bridge (DSA keeps host
  addresses for entries on foreign ports) keep the address.

Proposal:

1. The entry records which bridge port reported it offloaded. A report
   is applied, under hash_lock as now, only when the entry's dst is the
   reporting port; it sets or clears the flag and the recorded port.

2. The flag is shown (NTF_OFFLOADED, the flush filter) only while the
   entry is still on the recorded port and is still one that
   br_switchdev_fdb_notify() notifies. A roam or a change to a
   user-dynamic entry then stops showing the flag with no write in the
   learning path; the flag goes stale but is never read stale.

3. The netlink paths that change dst or the notified state of an entry
   (fdb_add_entry() for replace and NTF_USE, br_fdb_external_learn_del())
   send the switchdev deletion for the old state, under hash_lock as
   they run today. The learning path is unchanged.

Open point: an entry that DSA offloads as a host address on behalf of a
foreign port is reported with that foreign port, so with 1. and 2. its
flag would stay shown after the last DSA port left the bridge. Should
the bridge clear the flags reported through a port's notifier when
switchdev_bridge_port_unoffload() runs, or should drivers report
offloaded=false for what they drop on leave?

Would this direction be acceptable? I would then post it as patches
with a selftest for each of the cases above.

Thanks,
Julius

[1] https://lore.kernel.org/netdev/9a0568ae-2f9d-4a25-9d34-65d1e74dc4fd@blackwall.org/
