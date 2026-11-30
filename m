Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067006;
	b=aiD5QxVtm609mpNzsP4HDy2kBDYCxLa6B968az9AUZsUtDQtQMJCbtYI3BEl6cAGbhie
	 NkvC1AlS1pwZsYhgr71bkFDgY+Ayj1NGLwW5pwh46seQ3gRPoFuKdcsCssL/YYpRJ5Byp
	 oJt8aMIJkISMlMw2SixwFNk4KGzAk3fB9jWf8r0bPkaer7L87dZm1S09Rl9e0IPu6q5iM
	 8BNUiwC/kgmxdFzAf9Z1neCq5TdHSg3JaJoeZO3RRc3WxmWZ4LwkbXiffhvxGxfWJQekl
	 4Im5VSMpU87HRH8pwKRfV8uytVWS10NeZAnGB3jPADVctv2OmJ9bwgcGqxWrPOO8OnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Iho4QlY/xJJL0ec9Uwi9pzCFVL/XhVkdQ5CW4XAwkcA=;
	b=SFlCSkdiBVazMoCQ6aa+WRDQO20su6XKPHrr8+bdUgg4+rqkd4HgNDEe50Pj3HyJI8ug
	 BLUH3WFBXMBvkd3zHBTk7A+fyjqbGzsZGC/EpSd0rNTdrXXHDKnqavpUafgNsCaexFA04
	 TuauQIosUvk5MNQT0wv0OUwJz0fjpg0VqqxTQYbMyj1DPBYzJ1uCGNDjsa4uYdAcjlBgq
	 4F+Fk/NFCgVg4NKkNq0+mIOvke4wQ27LH89viBoktCX4OaH/fULazU8NEpcvTCbN5mxo4
	 A99/htB5hKCiWZvUDdmwMxtVKFqyGiTfDDuoBrZuwdiNhmYjI68ERGOgEH0ps02Ae9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic6y9Z48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24359606A325;
	Mon, 30 Nov 2026 19:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic6y9Z48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86BF1F00896;
	Mon, 30 Nov 2026 19:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067005;
	bh=Iho4QlY/xJJL0ec9Uwi9pzCFVL/XhVkdQ5CW4XAwkcA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ic6y9Z48MqlzqlchcQ68JO6JsvsVTG2RfD+xE3PI/Q/AI4W2E0TtH3rU/2LLdCZCg
	 KZfHgi0WOkdWmUSymfdIwiklGZyPseFkSAEpo11M/BpzGlR77JWRBVKPMUoRopyl+O
	 +D/E1TJby9sK61r4rpwSiMVetxrCbEJ5ooFyrX2MYhTtsVw6w3/TTfqMVOMU2iXXNG
	 wyWcFUhYuMUp7/k2OQJzf06OvuRW+fVftMDMygkSYnC0JofZxcq+PIMMyIqAnvbxAd
	 O6ZSUReG4lwIDDbAnxByutrvVNFPwgLvDsqINZuFCej3Wj5giKjcA4ZSWU+ixb2ia2
	 81qwLQBcx4m2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AED2239E8A71;
	Mon, 30 Nov 2026 19:30:05 +0000 (UTC)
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
Subject: Re: [PATCH iproute2-next] bridge: vni: fix typo in error message
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179606700458.3979689.1292800302138566752.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 19:30:04 +0000
References: <20261126-bridge_vni_fix-v1-1-2e8d5694fee6@proxmox.com>
In-Reply-To: <20261126-bridge_vni_fix-v1-1-2e8d5694fee6@proxmox.com>
To: Gabriel Goller <g.goller@proxmox.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, stephen@networkplumber.org,
 idosch@nvidia.com, razor@blackwall.org, bridge@lists.linux.dev

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Thu, 26 Nov 2026 19:07:16 +0100 you wrote:
> Fix "ternminated" -> "terminated".
> 
> Signed-off-by: Gabriel Goller <g.goller@proxmox.com>
> ---
>  bridge/vni.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> [...]

Here is the summary with links:
  - [iproute2-next] bridge: vni: fix typo in error message
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=7f88aa3c8bab

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


