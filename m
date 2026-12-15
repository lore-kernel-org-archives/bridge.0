Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324705;
	b=FUS1c7DQuTsjZNqoaGtypcYqjiccIZ2pZCT0RSeX+GLnYyEXjhLyGsUcOgvm19tjQS8j
	 qGDhVHHrvMTIthdb2lITomThVZpslZMd6axu8C2Esu/mJOHkmJIV0mUG4+zZuhLTLBYjr
	 Q0rbOf4QXySn+Da0J+/+a5VcOCQwTqBAgP3zIXn6x1exwZ/K8UTYTnAdQeg0YuFYnx+Zl
	 ho50Epv2q7ln7U7iZzOY3zlAiqEb4Hzo4YMq/gKq+vFICIJet7hIaErePV8CYXB5OrLs4
	 x/fftjjdTV5oD34oJrgQGH0Y0P5vi7E2hwFQbTRc7svE9HuTj7OP8HykaJ8gWv6t1yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=v77UgAGgEdcYazYILAM5+CfU6DLzN1XiCsTfDI81p5A=;
	b=eEqmh129G2w7NAROyOEvYk5H+cXmVLcakht4PdnSEMuzr2dU+zGuyJVib6yF6Q8cMS3/
	 AqT3lcHt3I5FG5ZNKYuN0EEC1WmsCnvAhLlltPXDRH5E4WOocj59akDKOvzjMkqDR/xOS
	 h5cVoT2kNSyMZmFvi8cOn7WaMmkIw1FuL1NOqviPiiKzaFFNzRtrVJxCcCXJv7f56NThO
	 zvoRlbAb+z/FUMWgkEP02uSyVuhHGMu490a/EBRiGyfTBI3tMX2rRwVIv1Y2n8QXCpSx0
	 l3rJauJBwqApVfpiFJSWlqcgjck/gny/sd36EMWiapDgggaaRnRnUdAP8XMx6sERr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ccc2ewtO;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A22C606A31F
	for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 08:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A22C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ccc2ewtO
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4272765e9.2
        for <bridge@lists.linux.dev>; Tue, 15 Dec 2026 00:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797324703; x=1797929503; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v77UgAGgEdcYazYILAM5+CfU6DLzN1XiCsTfDI81p5A=;
        b=ccc2ewtO26iTjEFcTIIwA7xXprwnwLgGXf97yAKvDS+4Yr3xPuVt7uiXlAqrOwXl/K
         RcL5GJ+u8VzGckWMMuzfv1mykXlk0ZZut1LbMqYaBz/7Pj958B9lrl0Knhx5bNOkvPM+
         T5576Ly3GnBubZm70hupHI0LSpMgA69NZgisvJ0ARJSQ1hJ5FMdgtL9x5bLpI/nntmkl
         7MmwyWOT+RQuOVOUeerPW7Pu60mZvXTgqPB77pq8seepWYgjPp7qXsPg9NWDBIH1XtWo
         flMyFfbQ3h1WngROR8MH8Csd+N7FAgSzY42TckifZbWQ8eHXz9Lq6ivNGFW06wDi6GUG
         x3EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324703; x=1797929503;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v77UgAGgEdcYazYILAM5+CfU6DLzN1XiCsTfDI81p5A=;
        b=TcE26IeOTGDiNU1FkFBSqg7V6rUSqVJWoKcGJeCqMgXbpjL0Hz4TsactCJet47/0o/
         ZhsNyEnljO0fhQOyFhRC3AM4Bo4tZubhrV9u9rueZH1Q5RItz0aakKTL91BGJ2fDNE2Z
         DVBJfgYHOeL1RuOSw2nlxor85PxyPKb+5JpzKOLfR8E/WTb2pMYXmTMPhIpJehODqAkL
         rDNcE+GK1JyWVNP9qviGsBmi/k2Md+LkZ5C/1tUeM53GVLJRzeLOz4lpXofk3fMFPyDz
         oqNjX1LFpuvdBP5EobwTk+czd2fqFuj4EhWVaX7es379xLj7h9n7eIy03wqE88Mg44j7
         yRnQ==
X-Gm-Message-State: APuU4Z+kRr0dvOmXXU0JdQTG4ypOFBNewA5lav3o9vKvMqZMhcW9KZw8
	UzVpg7mvycqn1fRxao9UKIGcbVMr2vfTE4LQFhCu7lGe4EIkjNYxIdsbO+jiTwIMwdA=
X-Gm-Gg: AZFdTZceMzq5ya3+LWThGTZd7mr2eGN2FiC1ixgSABa3nFo8cPe+21dFBYgiO2ZccGe
	K0B109WPftYjFfJPkzrArRXpkKYZG/dRkYu853mq9Mwil9l5viKvZbg/I1Az6C3yYbNr3ZTPKqj
	OSJBSt9ibYkJZzcgPt6DsOF/1qZqBKiEAWJINtWRdtRYJr5nl0OV9urokLzmIcTMyrGZHF0S/7G
	Wbqrsux40XPsvaeDSV63RhjWhO/rFlDgFNSkELPhs8ZwWur8SnNwbilEiuVrP6vFAcW/I0XXx4z
	7WVLq0HXfuyEV1k9PCMHzFF50gqozfogxfqSXzIzgz7S4Y3O9E1BsvHTZfm+VVKKcEjOqFsb4L+
	qTYd/OaITEcBIOlYWOOGzoPfRRnOhRIk//U2Z6qklwDLlonoGf6ZMHqhYXERJcvbri7R/ANFmH+
	k0dGtEDq26c1Nkk+nJKjGILsIOSWuOb5NU5JUwvNuOOj5pj05jsLIa2H4bkT8g211o0eEmEWcib
	8+11I3lBjyZ6J6KS4BC1hdmo1JdphVOBDtWnKGlVhvYfMldtz/tbX/52gphXhUE3QgOoMVzhFUc
	Q5I8T3UTXGqU6R4vKFncZ/sI7E8PP4sb6Bxt6WJ/1GAAbVXUQ8w3AI4k1MM=
X-Received: by 2002:a05:600c:5246:b0:4bd:8168:edb4 with SMTP id 5b1f17b1804b1-4bd8c50829bmr20825965e9.35.1797324702495;
        Tue, 15 Dec 2026 00:51:42 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80c025c0sm65965525e9.3.2026.12.15.00.51.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:51:41 -0800 (PST)
Message-ID: <eeaa1d99-0173-4ee9-9fb3-11cb29032ce0@blackwall.org>
Date: Tue, 15 Dec 2026 10:51:40 +0200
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
Subject: Re: [PATCH net] net: bridge: switchdev: remove an FDB entry the user
 makes dynamic
Content-Language: en-US, bg
To: admin@wizle.tech, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org
References: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261215-br-fdb-dynamic-v1-1-ef29044e513f@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 06:35, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> Since commit 927cdea5d209 ("net: bridge: switchdev: don't notify FDB
> entries with "master dynamic""), switchdev is not notified of an FDB
> entry that the user added as dynamic. The user can also turn an entry
> that switchdev holds into such an entry:
> 
>    bridge fdb replace $mac dev $port vlan $vid master static
>    bridge fdb replace $mac dev $port vlan $vid master dynamic
> 
> The second command clears BR_FDB_STATIC, and from then on switchdev is
> told neither of the change nor of the deletion of the entry when it ages
> out. The driver keeps the static entry it was given, and the bridge
> keeps reporting the entry as offloaded. On a locked port, the switch
> keeps forwarding frames from that address after the bridge has
> forgotten it.
> 
> Notify switchdev of the deletion before an existing entry becomes a
> dynamic entry added by the user, as br_fdb_update() does before an
> entry moves to another port, and clear its offloaded flag.
> 
> Tested on 6.18 with an RTL9301 switch and the out-of-tree realtek DSA
> driver of OpenWrt: after the replace with "master dynamic", the switch
> no longer holds the address, and the bridge entry is not reported as
> offloaded. Not tested on other switchdev drivers.

Generally we don't care about out-of-tree drivers.

> 
> The cause was traced, and the change and this message were written,
> with an AI coding assistant (Claude Opus 5.5), which also ran the test
> above.
> 
> Fixes: 927cdea5d209 ("net: bridge: switchdev: don't notify FDB entries with "master dynamic"")
> Link: https://github.com/openwrt/openwrt/pull/27135#discussion_r4816632623
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
> A copy of this patch sent on 2026-12-06 went out through a mail relay that
> kernel.org refuses, so it never reached the lists; some of you may have
> received it directly. It is unchanged apart from being rebased.
> ---


A similar change was posted in November [1] and it was rejected
because of the same kind of race. The fdb flags are not protected by
hash_lock on the data path: br_fdb_update -> __fdb_update runs
under rcu only. When a non-sticky entry moves to another port it sends
RTM_DELNEIGH for the old port and then calls fdb_notify(RTM_NEWNEIGH),
and br_switchdev_fdb_notify decides what to send to the drivers from
the flags it reads at that moment.

If that happens between the RTM_DELNEIGH added here and the
clear_bit(BR_FDB_STATIC) further down in fdb_add_entry, the driver
gets the deletion followed by a static addition on the new port. Then
the entry becomes a user dynamic one and its deletion is never
notified, so we end up with the same stale hw entry this patch is
trying to remove. Sending the deletion after the flag change doesn't
help either, the data path can read the old flags before the change
and still call the notifier chain after us.
    
There are a few more issues:
  - NTF_USE is not covered. br_fdb_update with BR_FDB_ADDED_BY_USER
    turns a learned entry into a user dynamic one without any deletion,
    so drivers which install software-learned entries (e.g. DSA with
    assisted learning on the CPU port) keep it forever. That
    contradicts the commit message which says the deletion is sent
    before an existing entry becomes a user dynamic one.
  - Clearing BR_FDB_OFFLOADED here doesn't stick. Drivers which defer
    the work (e.g. DSA) set it through SWITCHDEV_FDB_OFFLOADED once the
    addition completes and nothing clears it on deletion, so if the
    replace comes before the pending addition is processed the entry is
    still reported as offloaded.
  - The deletion is now also sent when a learned entry is replaced with
    "dynamic", the commit message doesn't mention that change.

A proper fix needs the flags and the switchdev notifications to stay
consistent with the lockless readers and this approach cannot
provide that.

Cheers,
  Nik

[1] https://lore.kernel.org/netdev/20261122192118.1204290-2-julius@bairaktaris.de/

>   net/bridge/br_fdb.c | 13 ++++++++++++-
>   1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
> index b601245ad923..d73478c6942d 100644
> --- a/net/bridge/br_fdb.c
> +++ b/net/bridge/br_fdb.c
> @@ -1262,8 +1262,19 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
>   		if (flags & NLM_F_EXCL)
>   			return -EEXIST;
>   
> +		/* Switchdev is not notified of a dynamic entry added by the
> +		 * user, so remove what it holds before the entry becomes one.
> +		 */
> +		if (!(state & (NUD_PERMANENT | NUD_NOARP)) &&
> +		    !test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags)) {
> +			br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH);
> +			if (test_and_clear_bit(BR_FDB_OFFLOADED, &fdb->flags))
> +				modified = true;
> +		}
> +
>   		old_dst = br_fdb_dst_read(fdb);
> -		modified = fdb_update_dst(fdb, old_dst, dst);
> +		if (fdb_update_dst(fdb, old_dst, dst))
> +			modified = true;
>   
>   		set_bit(BR_FDB_ADDED_BY_USER, &fdb->flags);
>   		if (test_and_clear_bit(BR_FDB_DYNAMIC_LEARNED, &fdb->flags))
> 
> ---
> base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
> change-id: 20261215-br-fdb-dynamic-0736d33494ea
> 
> Best regards,
> --
> Anatoliy Oleinikov <admin@wizle.tech>
> 
> 

