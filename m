Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594237;
	b=MJtdl+MELkEmp3eSvRTBsHEBVDpi634oJRk55vBauGdSH566LwHViJCK0Y6h+9g4oNqd
	 p0amEaUpOwcuAcCpChbYRn9u8A95JyGgG3yfHCliVss6uwAC/3Hrpq1b5RxpkpTtj4dq2
	 t5hH3XVuRtKc+IBQx10zMwp1qSiypvVJDpmYwj7Dp0IbZEPYoogns1u7XegjiMZ+WKYwG
	 zLNwlfAOYGfqcGJOrr5MwSJ8PSpjS6n4ikcd7Ce72+Q0YSDW6zkA9oRdEgmpDmE0K1x0s
	 RS8lwEya+OwQcHWM+Hx1rGxLEKl2gxud7RsKBzcxTwgqpo41btL1PzipWZ2zl+aDaZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9g5Vr+RUKwgy3kL9bqRbICUveraCdWlR8ipZzw2CnuE=;
	b=MYTSnQkpOgwWRoeFjkTkcpGhr34wAS9laqeOXvm1+G2egOwLxI5PEy2QrTyIki1GiXp6
	 MYHbF9y69FyjY3Ti/ZTmRA8z2Y68/p9GKPTJA62gf4WBdwQlqdq8iU6fJPJdIsW344me8
	 bvjZEBjRNpOHc6J36g6reyhigurtvvFPPzmGgTuVq/Jx6Fny9HFaq9lCqlU72RAIeAaRa
	 yFSzFIa8eMCd1BKvaK9w0c1Bshy7IbJQXYQrHuas/KpRGen/39woWZQ5jDAkhdRTATSNR
	 Ji9SGmDhHvAhnoM5BjIM9VDrjIiQLe00kf4odmkFd7ZoZa3vkHroF+7PS5uWGRpkIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=p7oyXhqi;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33A6606A32F
	for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 11:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=p7oyXhqi
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so2741639a12.1
        for <bridge@lists.linux.dev>; Fri, 18 Dec 2026 03:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594235; x=1798199035; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g5Vr+RUKwgy3kL9bqRbICUveraCdWlR8ipZzw2CnuE=;
        b=p7oyXhqid4KsRCHqCm+NwrmflVn15RFud2WrZ4wvXozq0HEnJH57kO0TSycTAef/yl
         zAqmjh9HxmHqRBTmmLdwA/mYXtoAJTr5Cq83kkFvdb/FqGUN0GovB+1bHG+4WRgY6mZb
         F3wMxSESy7xu4767idXITun8EpLjsimBPgK/JP8dXFOq2blu+jlSRA1H+FZVGBOlUoSJ
         YU+jxQV0KVP/xQ0WYQtkk/KLztGlCvDlcP6P5SKG6xNq38tIIXWniwAtI/66s6fndhCs
         lbKH2wuuzRAYjgKIOEdRdJ1P6cp4UmKkUGF5/mpZn76XG7mInfcgyylIBn5/xje6rHx2
         zlmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594235; x=1798199035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g5Vr+RUKwgy3kL9bqRbICUveraCdWlR8ipZzw2CnuE=;
        b=FUddIP3kXGde2yQCLFpKsY+KvMg7owamewBc8VKTrhiYdFqIoPssCq5axi67CjW9rS
         eOKENrKIWzMX/x1hgc0G7r84FnVnuhJnlyHHOsa4Bxzt/t2LnkiQU35NgH4t9ThJVOdD
         8U/C/BZoHb6CjtlIKR+9ZdwWUuahz8In4y28WxqJR9X27dSxeEAW+2aCZYThDTY6cXvO
         nsUMe6uFu8rtq4uyHwX/E7+ktQFu26bxDQp2393ItZhNCQHHqfL/FeW4hRTRx9ULwyO7
         x7tAudjBuvWk+Q23dBYIiMJujP1cd0DBwnb5JB6RSpkBAXlDEtHIEK5AH46JIKRp9/K3
         ijIQ==
X-Forwarded-Encrypted: i=1; AL+hErG1hLtq3DS7cmYHNSuW6LxAMrYw9e0OEkAnSTOtSvUoEW/zcl6sWDwtq9KX9nqRjJcUi82MWvo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZEzCWFCElKLhrV3jsHVIwic8vbeUpVVk8uxe77sMqCzonCPzH
	Fyml6t6vN25OWh12e0Gig1ik2BMSU7w12VPFG4sOVGJH64+qFnGlmh0jn51/UAklkZNbrJl2YK4
	FOMAk0B9A
X-Gm-Gg: AZFdTZfyMWFtHnD7iTAhrlsv3OjrrGBeMZtFUvDaAZBjly7mO9iIpapx283ZMI6vCGb
	Y7jAaXxOPmezhjNtBSJxl96L/fuhkYlCjEZn8mUDlL6TPxWQuEYLl2Sv5eiqmJPSPeaHGsod8of
	tPPXpdB6eF/7Qhnnpi30ndxp5WtxsvHf3A5hHo6G4FOoroAHZXX1jkgZ7ScYWqCBsa2NsnaaymI
	bgQGhlwy4MMnwmDSCLyv/y7prCwJ6/ArcpZk3iEtx+Sh7zG+11NrlyS2unidXY8hmLoT91fCaks
	jj9QyIPSEaT7vx6QvzpvRZy1efTg5jyQ6yCD9qaG8hdBVyWJQW5JUe/rkquBSrxi6X71WhjYFCQ
	xiFJu2ykNnIXqhbxTLbKr9f4c7ftNKfDfYlpkoi0vMvwU0QnqfSQn/phn60OpESuWqluTerWSEZ
	sKybHDchvU8YRdS6HfB8rdjUCvNsdTBGYWLKLf6E5ec26roBnkDSdsi1TXhMDU3EQEmfoq2e1+S
	RPmg1w2tpaf4FJtmle1pr/igVeYlsgxYkQTjzu8eWHQOrf4CV39KBZc9L0K+smJpsorinkAr1eF
	ufKzuHuSzxvitun2Z5Tq8WBJV7fbLJ0lNBkpK6/mYtpb8B4/vsvNRjOUeG/drjOfwtX8vbl8+aw
	T6T6VBzWMF1xxpsj8jhraQ0Hr2s0v0EjZNVLMXOJOA7kAgc5kHQJPl4TPoq7ldIAQtBwqEz+M+A
	fCAVCJONOZs2PBbFyJB2+y5vcStk/yGQBxLEPHpYxavVG275gsul6oz1Wp8T1WBTvr0v/vwbFfK
	3nOF8+sDmeqftaE2tub9+OMUf6l29oSa9/qNG+5a57C6+q2ejUl3TVu5MBkOBct0ulDdL6WE+UC
	E5cctwMXLOcKt2Xvgh2CZb6dqJL4Ot0AruM=
X-Received: by 2002:a05:6402:2113:b0:6c1:e2d9:c7ab with SMTP id 4fb4d7f45d1cf-6ccb013b79fmr1056318a12.30.1797594235057;
        Fri, 18 Dec 2026 03:43:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm2809935a12.27.2026.12.18.03.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:43:54 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: olteanv@gmail.com,
	andrew@lunn.ch,
	razor@blackwall.org,
	idosch@nvidia.com
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	willemb@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: net: bridge, dsa: a TX-only signal for TX forwarding offload, a proposal
Date: Fri, 18 Dec 2026 12:43:54 +0100
Message-ID: <20261218114355.1184710-1-julius@bairaktaris.de>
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

Hi,

skb->offload_fwd_mark has two meanings. On receive a tagger sets it for
a frame the switch already forwarded (dsa_default_offload_fwd_mark()).
On transmit the bridge sets it to ask the switch to forward the frame
(br_switchdev_frame_set_offload_fwd_mark()), and tag_dsa, tag_sja1105
and tag_vsc73xx_8021q read it that way. A received frame that reaches a
DSA user port without going through the bridge's forwarding keeps the
receive value and is read as a forwarding request: tc mirred redirect,
an ifb hop, the netfilter flowtable, nf_dup, OVS. So does a frame the
bridge marked that waits in the port's qdisc while the port moves to
another bridge; it is then forwarded in the new bridge's domain. In
QEMU with dsa_loop and the dsa tagger, the 28 frames held that way in
one run all went out as FORWARD frames for the second bridge.

Clearing the mark at each of those sites does not close it: I found
more paths each time, and clearing it in the bridge for ports without a
hardware domain makes the bridge send duplicate floods on drivers that
set the mark without switchdev_bridge_port_offload() (adin1110 and
icssm-prueth).

Proposal: a separate skb bit that only the bridge sets, in
br_switchdev_frame_set_offload_fwd_mark(), next to offload_fwd_mark,
and that is reset whenever a frame is received or scrubbed. The DSA
taggers read only that bit for TX forwarding offload; offload_fwd_mark
keeps its receive meaning for the bridge and switchdev drivers. For the
frames already marked when a port leaves the bridge, DSA would send
them as standalone frames when the port's bridge number no longer
matches, which needs the bridge number in the skb or a reset of the
port's qdiscs on unoffload.

Is a new skb bit acceptable for this, or would you rather see the
bridge record the request elsewhere (for example in skb->cb, which the
qdisc layer reuses, so the qdisc case would stay open)?

Thanks,
Julius
