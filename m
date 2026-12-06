Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549189;
	b=GgqoA3T9z2b8GLKC3Z9Ou8C3H9M5XgbCJ7r8PX4sjEl6G/SMWAa84kIGGswY00tx7KRg
	 2OFpymCPR41pdaYqEv3BeLvZ/C0dOPtfKV5dLe8MJuMP0fBssnxlQ3oVW1MD2IaJ91wRk
	 gD894bwO9j//IGw9KkNb3nQOcj1BTvmE+XDQrZ6jHNBjPyhxMoCiv8BGEAeGflneqxjD4
	 5L2vjAQS+H74CTs/MU7t69DirzzxV8ybnZDvNhRj2ywaIFiDPZcfK2tdv5TLEB3WTbkhY
	 v6jJlvhi2oVHUFE+v+BOwtBh66xb+W4CvpqUEODF0EbgTTgmsV2ts7CubOrNBj4Hm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=stbf2hTl/X9GF+EXiLYwgr02S0s/TKCFHlb9hFwSWvU=;
	b=Zgnf902ndpccDo7LjuTXQqXL+4FBSXxx71lGPtKpKL6pJ8e8zQuz52Pl0K4w6oVTqb3N
	 itcZmNM9A1EqEjRoEGBTDpg4HA5HlLwK8EHb/6stUg/DkJIjq5Kazv0MY0QlCsWhxmhZF
	 PmEO64j3RbTYAlrnRjtQM9U0wyLbl9Sxlc2wq0M1Q3EY4RlHOd2TkuXZ+wILgC1nllh/v
	 fBhsdS0s6BZJGT5d4IU6c67XoojyR+iTShDaGILOr8pdQNia5pnfQTDYkVSIHt8CkUGGq
	 Zr81Yo6LNMiyJO91jOhv9i6XAEdwg2pHRR522al9gw8iYfGH5rkrMyl5KbsOhk5BcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FzyrG+oG;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFFD606A324
	for <bridge@lists.linux.dev>; Sun,  6 Dec 2026 09:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBFFD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FzyrG+oG
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2944291a12.3
        for <bridge@lists.linux.dev>; Sun, 06 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549187; x=1797153987; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=stbf2hTl/X9GF+EXiLYwgr02S0s/TKCFHlb9hFwSWvU=;
        b=FzyrG+oGntkJbdQRalZdfVHxb2VRbcNBBM9yL4TVQtvRXyniP2DrT5/X8PkrY6Um/t
         L8NMkZH7q3eHWD+oCzlTGdXTWN/gOKbtz4E2MbDwi03Tiig6agW98rReSnhll7uk6BCB
         b3Tq4lz41Ij/nJXuhMBE76f4x9p0ZrDTws4IClPJctgPBYzuM0oMGvXi0KKhYvbfc4IM
         FWHZOr/JqoUjfysWuQkFKkIoYuBspEtIOR3PLhSiyVz0l6aQFalIFUcpmow5r66i9Bet
         D1HdpiG14NYsxLsqFB2OHjeZJpQe9oLlCGHoCHUtsEqcu6iCjKJJRhDYgW9lxBrvh6bz
         hOmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549187; x=1797153987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stbf2hTl/X9GF+EXiLYwgr02S0s/TKCFHlb9hFwSWvU=;
        b=fsl88+w1HwVoX2hshd2WVqPGT5HsI9SfTp0D1Ycv4mpcmxSzhDrkY9kfCTAVq/ZqOf
         At+gLJTPAheCx58ALF3Juxrhk+gBsoZH6sJnX4zPsd3o1eG+HZNagoVyp0aW79bpPtc3
         SKpDsTBoqNPfwyT676fzKNm/3iOD5sCxaAnoonTUdIEphvPNXH0+8omV6x3xurZwcYVJ
         yDSHlEtVy+w/CmIVSsijiDVW7BG7vYpGFlRHzYYWslVCVPwFpj4Eanw2g/jglJrsA+Nt
         gVwSe7n0Kr3wEhT3dVt5+HE5c4OszPNKqcDdWoRjuDwWu9pbqG/UinDi1QemaM5S7LYd
         VZ0g==
X-Forwarded-Encrypted: i=1; AL+hErFHDV1rVRBPLHb+phl8WLd3H3x+EDDXhJLyKukmfAJU/1m8MpvHV9fcxwKGTrFAxd7sCf7owaI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEgZKc8XWm+nr8yjH2Ds/knpRXjcIB/De8DBsDkxpDJkTTskMM6
	IKsCJcdNVPw6N12yevjpBg6MyPm1n+ew0Mv5Ty2/uzQvUoMtAaYTmzMLzKUPCOoW8Q==
X-Gm-Gg: AZFdTZf23gw93G8UGOCbGwffNM71OYJE+LRg9RcTC4IzgEz6ekDz+FYvowVJsSv6Jmg
	cJ5E9u96Cl5FJu9VAiXiOL9AdXwkZZEcks5Pt3Nq0SEuoC81FA1YY8mvmuJ9kKzKs6QEByDtPln
	/SBNKhD4Q2R7qPhiuNh8cXcPzfdbfpx1DbQxl8toKd+LNit5yqpPCaQdibx6h8VsyX6lVCztljF
	PTrtW2yGhpfXjY6/QVAcN5k5GhupRYi69mpG//8vPgnqDf21wmNTn48AK55TFzOVjwTxCx9pqwf
	IBYXqvNJlWun+3cf3kZMIihtuuatqYtY69adcXItXzRA4TPYIUaYBZWfnvTtv5z/mANoHEEBvRe
	y21iDzLQpBBjGh7SMGfVE5CqMIeYEYC7hxlI+fs+DG5rwbQLSmsVSjT0urWdVCQsUJsPvWN9hz6
	Yq2qIWTxoRRHYEJ7cV7opDd3N4pJ+xtVhzrYbGD/Q69Jq7ZlAj5JNC301UJA9VUMDX8kY7YsqbU
	nOXo01hPmT4sbEohEFMs4jhyfQFQT8Duu23ZDgi3fIIQdVtRSVG+Ia8ibCfN62FVNpUjNdZqTzY
	yHs7rKI87rlAIR+xw+pC940gWEiP6lYl6JPtZfsWssy2/VGKM+cGK4pzrZueDTEFe6Ii5ryV4sE
	ljuCbyrhKvrn3ClAenoUCGjDhRunwwG0Ntwp8fN28yAIPsjHhaVSXcLP4LzJ48oyOjczvPapTlF
	fGAq+c2KAEXxL3PSCZKPMH6Ljpc8SNtWsbb0MgxWLRI9Zd3N3g0g4vBZXXGX1gTSHuYFBBlRuyi
	t/OiYq+om1zyoAi8e1d+g5SdTsxlaYdh5Qk9nHCjcN5GTzObSLBtX+OvlnKM7JVMQg13US+bC3l
	z8/J40XBwGV6oCYc9W1FN1QnPjI8RR/cu4QSRY1YqY0=
X-Received: by 2002:a05:6402:2b91:b0:6ba:eaf2:156b with SMTP id 4fb4d7f45d1cf-6bcc1f3d650mr4057795a12.38.1796549186772;
        Sun, 06 Dec 2026 01:26:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc01c4c0sm2245223a12.37.2026.12.06.01.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:26:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	razor@blackwall.org,
	idosch@nvidia.com,
	alvin.sipraga@analog.com,
	f.fainelli@gmail.com,
	tobias@waldekranz.com,
	linusw@kernel.org,
	paweldembicki@gmail.com
Subject: Re: [PATCH net v3 3/3] net: dsa: forward a marked frame only while its port is in a bridge
Date: Sun,  6 Dec 2026 10:26:23 +0100
Message-ID: <20261206092623.113031-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179651067106.3148.13104164913848720920@kernel.org>
References: <20261204222045.214014-4-julius@bairaktaris.de> <179651067106.3148.13104164913848720920@kernel.org>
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

On Sat, 05 Dec 2026 22:44:31 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does mv88e6xxx actually follow the rule in this comment: "The bridge marks
> a frame for TX forwarding offload only on a port whose bridge has a
> number"?

No. In the two trees you describe it grants TX forwarding offload for a
bridge with number 0, and the comment was wrong there.

> Would the bridge's other ports in the tree stop getting these floods
> altogether?

Yes. The bridge skips every other port with the tree's hwdom, and with
this patch its one marked copy leaves as FROM_CPU to the port it was
sent on. Before, it left as FORWARD for the last physical switch, which
was wrong as well.

> The commit message says such frames "now go to the one port the bridge
> chose", but it does not say that the other ports stop getting floods.

v4 says it in the message and in the comment of dsa_xmit_fwd_offload(),
which no longer claims the rule above.

> Could this be fixed in mv88e6xxx_port_bridge_join() instead?

That is where it belongs: grant TX forwarding offload and map the
virtual bridge only when bridge.num is set, so that the bridge sends one
unmarked copy per port. It is a driver change, not part of this series,
and I have no mv88e6xxx hardware to test it on.

v4: https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/

pw-bot: cr

Julius
