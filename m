Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745427;
	b=TLK/ThBsxUOb5KgvQqe106wXKt5T6/7bSbGx8tQY78Qv9gX/nGvbZUV/Hji28rThD0CL
	 234+dw8aCW6z98io3w0YtmjgU0I8S54mHMIu/5jBVauNVpM2KLtudOZ5x76utqqrNQQIf
	 M4WxA1sr+47tGTSmdkv5k3fkIQxRajmCyxAP0H08Je8u5J6VS+vfHjeCXJLfBSLxjagGR
	 K1xZuclNpYnY09zLEn7yOQMRkh2AhEziqvDE2rXO2UKs3Xc52tQ/6N+znvv9ICxfMV4sG
	 FliRxDr8wL0T5SaKJUUZiBo0IMQzExMZfbZhbXPcmpS1pnBqQCVmCLrOhe21wnxKuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745427;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZghT8w+9G7FgOyifZBcIlRc4Em/hReAl9qKX8ifqwpg=;
	b=qRbuc2LT7FFDmYrsCLAxmkaUbOKYbEnmJYfhONI+gM3FT9h6fOmn8YWAgYOWBDHnSa/s
	 rtMSABComxDEeCa0ZMMDrdS0dAW7mDnMVK+QwwvEqwzET/kSxBsbnWj0axQaNW9PtTifc
	 MrFgFO0BS1txagLkMPYqMmZ/GyxZhj7+siju/h7E+s9FBD9RYXQHfsOu2MpQrvlAf1Tb2
	 HQdSCu6ELPWICIOKh4cCZXt7/i0rqr4dKM8H7BXNfxWlikrdlljDokHdMK9ab0hZjhZE9
	 QIJ+Gp0HUZSUxzv/X25XGTFJ3Cd4x7IURAdEYJgkyzht9Z3hWfA/DPghxDeevWlllXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcNhtz96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09A8606A689;
	Thu, 31 Dec 2026 19:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcNhtz96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2381F000EB;
	Thu, 31 Dec 2026 19:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745426;
	bh=ZghT8w+9G7FgOyifZBcIlRc4Em/hReAl9qKX8ifqwpg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jcNhtz96oTjOlKO5nQzzg2pn4CH1xl1NjpEHi6SYhNfMqeQ/vbMfA+D5/NoeWtvi7
	 YZtG7GVxWIahwKVGAItViFIfVZ6puxQOTO1/xuOW20qjKf2/XxLZiNAEE0O2htU5FL
	 Vhn3xOrUyEw72fwyxC2wM08EptjNJ30BDevdMPjKJryE4dIwFMS7oboIAvJwQQrI7X
	 9yUeoT2ilyNJYBWKHPWrmgrNMna9gXfmlx4PAbyVOierMowcKBzUwWIwEwzH5N2ywb
	 OIG4xI1jOwp9NquAyPt33B0uN1Vlob0FzGGyoaYbU7CIbDXyupXfvY8G5yVWcSsj56
	 LwVgy81v5mOCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6B47380820F;
	Thu, 31 Dec 2026 19:30:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN
 hook
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874542528.4157065.17464005331729638112.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:25 +0000
References: <20261229112549.769437-1-idosch@nvidia.com>
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
 razor@blackwall.org, horms@kernel.org, jiri@resnulli.us,
 bridge@lists.linux.dev, karol@lacina.io, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 29 Dec 2026 13:25:49 +0200 you wrote:
> Frames sent to the LLDP address or to the Bridge Group Address (when STP
> is enabled) are passed up the stack on the bridge port without
> traversing the bridge's LOCAL_IN netfilter hook. Only the destination
> MAC address is checked, so any frame (e.g., IPv4, ARP) can bypass the
> rules configured in the input chain by using one of these addresses.
> 
> These frames did traverse the hook until the commits cited below. At the
> time, frames accepted by the hook were re-injected to the Rx path with
> skb->dev set to the bridge device, which broke the kernel's STP and
> lldpad. This is no longer the case since commit 3b2e2904deb3 ("net:
> bridge: fix per-port af_packet sockets"), which made the bridge pass
> such frames up the stack on the bridge port.
> 
> [...]

Here is the summary with links:
  - [net] bridge: Pass STP and LLDP frames through the LOCAL_IN hook
    https://git.kernel.org/netdev/net/c/210e6f3181f6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


