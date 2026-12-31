Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723166;
	b=ATPWU9C6gROPtPn/eob9GWcAuDuZsmC5SF1ki50PWa6L6zMmsXSQyhAv51aJKKKuPtSU
	 Bu/jcOQXz+nkmGkXEDlTdBMe+c9OEInYyfj4iuMjT4bc4fm45CRuBAt+8WHFIfEstGkaf
	 DTs6G4pMNf6qmmUNllI+jOPldp3C65ELBJQFkCAzUpZLQ32sQpqfILmZnKkIpD0ZrXkkV
	 qkyLNCg2RL7T82M9Xtc4ts/lZ7GWp/JV7bT5EfB3n5nGp1PpSbR+dMUvieSGmVlVUv7T2
	 n1Dwf1K1HYkLORRfarqXzdQgTsmYddhaPuEpAV5IgCnScqajbqIsaIqw9CqM0arjY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QzjVYvclwwmmaqqZKGkY7VD4vxLgB5xW0+TCwBmTjUg=;
	b=BJN2FNE222A7j8sCzWApHBJFNBkkEz6Wa8F9mioSosNSIErDMGcWYpg+opljMIJYU7io
	 J5CJa42zGOSyWZPtj5WgtvMSDJ8H8xWn+6QClhItrdD39DgwmtYU1zF/Y0tdB6G6um1fy
	 5Ot/BnxEYnVA3fQ6ZdY5U1H7B4lx+y+bS2hW2zhHnAhL0PoVqlzLh6qMt84h+sGqVFYQl
	 8DRtuU5gqOn89bNRvxtlM2zpqOcjmi2ziEJB/ej5/e8a5l3pR9XbEX3M0oCg8WY+0QfLW
	 eamIavTsgjkwDQgwo/R9BC94G/FcaaGyjCfTz0VFsWqyqBqXBPxttMsG5Ug/sWqtPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=gk9SEa3+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A3F606A685
	for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A3F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=gk9SEa3+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5205143f8f.3
        for <bridge@lists.linux.dev>; Thu, 31 Dec 2026 05:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798723164; x=1799327964; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzjVYvclwwmmaqqZKGkY7VD4vxLgB5xW0+TCwBmTjUg=;
        b=gk9SEa3+zdKNVW4cTcCHoOecI1Y0KZwcprBVUDsBgSctMgg87/4LRFXFAEPGVhgYj3
         K1aA/Yr08XJwIgNt2wCKLca3n7QGwpTCJ5yrA1kbp9hm0XFsHav4f4u1yfrhBihIcfad
         vraWkOVHArqw/grYoHkjIpo8lLoscVAgHKUYaDUh6riuW6JenB1F/HXr/y/A0V1PrHc2
         b5d6AWMsj3EyDecFRQbaa2fHBZ0/SfN1nzo3Ev87tk1+6bclLNJ0chZc7S6lRlrK9P7c
         nusKdkE/xy92sTDHhIfWRT+8tPf1HZtSU9e/+xAbW8XKMH9e7fo+pX3M3IxGsCvohOta
         z5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723164; x=1799327964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzjVYvclwwmmaqqZKGkY7VD4vxLgB5xW0+TCwBmTjUg=;
        b=vswK19tFvDgS0JxWRgI7qhbJAfv8L7GfgUx+/Fs9SBf8kWS86ULDD6+Yb9r6xcXOPU
         bbcTI6o9JXPpBRvFt//OIFUAf1H35ZeB+nBWd7ULIQlCwEKYvjuDUyOQ+9iP6k9ROpvg
         xd1zDMvh5unAczK0x5VYlUohKSOpBMazolY37D7qzdKcu91X+BqbfJEIEtdkBucT5YUz
         n5KWvtm7U3yzwTRYI03Ps/GSqWdqTII8TNwZUjE9qqNiPPTdTRhXk7HsQt1wly3H2GOh
         iOhUCgEIOjibnKoeZo3Gg7NvXyklFd9E8NIF1JXgDj7Th2U+AgrGimsKQbSHWgmwbwGs
         sl7w==
X-Forwarded-Encrypted: i=1; AL+hErGfB8Qm8fOPdoAi0PhlH3EOiZV5Y8YopQG3IU9JSS+88zp0gQqHxc5rb7lLmGJiRElywPiyz6M=@lists.linux.dev
X-Gm-Message-State: AB4q+uH8a6mLsBXewiWvxUkgY4SS3eRNQks/CybTn1/x57TTgynPwWb1
	py6fkkZYAE0nuKakNxZZWEx95E+lQk1alys6PscMV9MSfaRGqLURhkykTQdc88lngJ0=
X-Gm-Gg: AZFdTZf/y92ZrBmpRDNabofRzLWelL9Huhn5ioYquQGCc43GRmQO5v/BjA5E3/dv78U
	umYlWxV1CC2B5XqhTR7YbUaqCjETV2wT6l+7dr4B+fdMpaSwxDIArFRq5XZViEFFNcjHO90a+wW
	1EWGuwdCBrQtzkVhsw/OyrbqCx1GiuPmLgoO5m6HiW0J7S7+ckhekYY+5QScZqksbsNF6ki5vUH
	M7BgrqN5K+cwK0niBSqmBwUs9/Sq2UAVCNURiop223Udtd534Jaf5j16EMuURlKewTZrS/H9lf+
	+srQw54COZ8hbQHIAuyvnBKPz6HTjyZ6Jyre/4p+7V5w/EfmTj51rxMygKkFM/qu8tx3ZcFKUya
	8UrJ+L6U3d2mDqZztj32v6yyQ9m1PyHHpT1xsgseepIv68m9u0zRu6r0L5jhvJ6blCNJY4r1Y8K
	DnZbUuFVoXsZvya+fJx+qBKGgeUXdTnzJ7/EbgGvbfJp+xh+s7eywZsjBI4fmjc1meTlDHvDWL0
	M1O6aZIKxtIfPgxzxI0N+6+VTc5ryJvWXBQc4+KLf8P8c8sWoiL8SOvti85jZdFdxHc8FUnK7fC
	gYVpqTzMUt2Es8IkoA3XzmYi2LaUYKjt1HHGQnHWz1PMw+b05oSNDug=
X-Received: by 2002:a05:6000:18a9:b0:4ef:83b3:fc2e with SMTP id ffacd0b85a97d-4effbcca0d9mr46943203f8f.42.1798723163563;
        Thu, 31 Dec 2026 05:19:23 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm24828208f8f.0.2026.12.31.05.19.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:19:23 -0800 (PST)
Message-ID: <876e5563-016c-4b45-967b-33687a233ede@blackwall.org>
Date: Thu, 31 Dec 2026 15:19:21 +0200
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: use RTM_NEWLINK for VLAN membership
 notifications
To: zengwenzheng@ncti-gba.cn, idosch@nvidia.com, netdev@vger.kernel.org
Cc: horms@kernel.org, teel4res@gmail.com, pabeni@redhat.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, bridge@lists.linux.dev,
 willemb@google.com, Ido Schimmel <idosch@nvidia.com>
References: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 19:49, Zeng Wenzheng via B4 Relay wrote:
> From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
> 
> Cheng Yongkang reported that adding a VLAN with RTM_NEWVLAN sends
> RTM_SETLINK to RTNLGRP_LINK listeners. Removing it with RTM_DELVLAN
> sends RTM_DELLINK even though the port is still present. Both events
> also lack IFLA_PROTINFO because br_fill_ifinfo() only includes it
> for RTM_NEWLINK on a port.
> 
> br_vlan_rtm_process_one() maps the VLAN command to a link operation
> for br_process_vlan_info() and reuses it as the notification type.
> Keep the mapping for the operation, but notify listeners with
> RTM_NEWLINK, as br_setlink() and br_dellink() already do.
> 
> The report described a multi-agent workflow and QEMU testing.
> To reproduce, attach a dummy port to a bridge, listen on RTMGRP_LINK
> and add and remove VLAN 123 on the port using the VLAN API.
> On x86_64 and arm64 QEMU guests, both operations now emit one
> RTM_NEWLINK with IFLA_PROTINFO. Repeating the add emits no event.
> The legacy link API still behaves the same. The test used a standalone
> rtnetlink client, without kernel instrumentation or error injection.
> Kernel selftests were not run.
> 
> Developed with assistance from OpenAI Codex.
> 
> Fixes: f26b296585dc ("net: bridge: vlan: add new rtm message support")
> Reported-by: Cheng Yongkang <teel4res@gmail.com>
> Closes: https://lore.kernel.org/r/20261022091618.3651826-1-teel4res@gmail.com/
> Signed-off-by: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
> ---
> net: bridge: use RTM_NEWLINK for VLAN membership notifications
> ---
>  net/bridge/br_vlan.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
> index f88b8c0d4da0..ecc8854d7baa 100644
> --- a/net/bridge/br_vlan.c
> +++ b/net/bridge/br_vlan.c
> @@ -2295,7 +2295,7 @@ static int br_vlan_rtm_process_one(struct net_device *dev,
>  
>  		/* notify first if anything changed */
>  		if (changed)
> -			br_ifinfo_notify(cmdmap, br, p);
> +			br_ifinfo_notify(RTM_NEWLINK, br, p);
>  
>  		if (err)
>  			return err;
> 
> ---
> base-commit: 6fd6541e74a6a6b6e5d5683230fd2df8d6eefaff
> change-id: 20261231-bridge-vlan-notify-d173bfaad830
> 
> Best regards,
> --  
> Zeng Wenzheng <zengwenzheng@ncti-gba.cn>

(+CC Ido)
No. This is wrong. Ask your bot why this would break uapi. The ship
has sailed long time ago. Also next time make sure to CC all maintainers.

Nacked-by: Nikolay Aleksandrov <razor@blackwall.org>


