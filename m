Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987872;
	b=CumyUeucsuPB1fLl3LgQYDx4zsEVkHSx+VKIz0BqyqK/UKqJBbdIT3q1BNx06+kUWDP5
	 qPOaBTdYAwKG5r+sG2rcIZFYC5/pHpvSW7nk24UzrkrKDg8gTQhUFbvBfWXOQKdrZ5hyM
	 +eO81CRwUG6EaDn5O2w28oFjrA/oWbW3RGrdxfK1eyDtIjTr/AGZtX/o6lbUxk9nqIofN
	 SSsl3xcwyJfjoLrwNYkDWS/6PBHgs4qBXDFLdH+A5damQCxc0c+2kNYFVkAItoAk83GQf
	 OG9zgLJGg/DAADda8DGuNPFfEzdTsbBakrk8UXrrpgu/6Dyg0AkhoIk09AteRw3lWdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987872;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bHZ9ixCmmehNAHJH7hdZA74pcrFja3LRxkpmF8fEt3Y=;
	b=Njl+/aupgjcayJUGQ536+B1qTeWghfTP7hL1uc5ZTTs1Sx1XTv5lM0eHbm9zRocUyGRz
	 VU9js4hCXBR2T/US0q67Tbi6OUT6hLMir/WcAtxcEoaHrhhI9FivQpy0QZd6my/ic8ppW
	 0DrYQ6zd6ttcgA8r/x/uKhERRE+0/96wGKuqOyQZiXzOqJgrXXF3OQbPc4p53DDTadE84
	 5owyFdZv1TsA3CmbrFJU6nmw4T/L3d2zhmVIyqiz8G/dPlJIHYd53gX6YvabXWrNBWjNm
	 DVRmJlsoBJITRm1SGj+xB60esB0gaXUBIWLpYw8+UUdWNKDGgqWkdMU2Mbr5aA7RZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU7NMoMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E159606A31A;
	Fri, 11 Dec 2026 11:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU7NMoMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AA191F0092B;
	Fri, 11 Dec 2026 11:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987872;
	bh=bHZ9ixCmmehNAHJH7hdZA74pcrFja3LRxkpmF8fEt3Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RU7NMoMyuRZITblFB3jzoqkytCd1m5EEYsjjfWfQwJnCkBMEiNUoGyiEsHJewOhdN
	 u2+d/lKJF93s6oyV2lDjbBhYf+Uerx3Un9mK1I1QAJqmAv/Zbsrz4PUyziaJ4Ut5rP
	 xTzP11+celDH6yXCBmaw3CTVHmcBdBa6iDGquS4NOczAYQN0+9CyvzyH9T4QJmKT34
	 a9Yr7z6hoh6VvLMQ+WxVzgRhKcJqT+UgRej5gn2T60en+BXMPVSPtEFTJnrms664nD
	 r/xm2betzVCOFfX/rWHmxbayvXtL7fJhG+vAu/PncCF86tVPO31eJUXFqu4XW+c81+
	 lGH0ZxaN9Ro4g==
Subject: Re: [PATCH net-next 1/4] net: bridge: mdb: notify switchdev only when
 a group is joined or left
From: netdev-bot+sashiko@kernel.org
To: admin@wizle.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, razor@blackwall.org,
 idosch@nvidia.com, andrew@lunn.ch, olteanv@gmail.com, willemb@google.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 jensemil.schulzostergaard@microchip.com, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
Date: Fri, 11 Dec 2026 11:17:50 +0000
Message-ID: <179698787079.3148.15080100016215654298@kernel.org>
In-Reply-To: <20261208-mdb-pair-v1-1-eb19e70f21de@wizle.tech>
References: <20261208-mdb-pair-v1-1-eb19e70f21de@wizle.tech>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bridge@lists.linux.dev
List-Id: <bridge.lists.linux.dev>
List-Post: <mailto:bridge@lists.linux.dev>
List-Help: <mailto:bridge+help@lists.linux.dev>
List-Subscribe: <mailto:bridge+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:bridge+unsubscribe@lists.linux.dev>
List-Owner: <mailto:bridge+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch's stated aim is that switchdev additions and
  deletions pair up.
- [Low] The commit message describes a user-visible defect: MDB entries
  on DSA CPU/DSA ports stay forever, because change events are sent to…

--

net: bridge: mdb: notify switchdev only when a group is joined or left

This patch stops passing MDB changes to switchdev, so switchdev is only
told when the host or a port joins or leaves a group. Changes to an
entry, such as a replace, IGMPv3/MLDv2 source or filter mode changes,
group expiry to INCLUDE and (S, G) block/unblock, are now reported to
user space only. A replace keeps the offload flags the entry already had.

Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/

> Suggested-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
> Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>

[Severity: Low]
The commit message describes a defect users can see: "an entry added more
often than deleted stays there for good". Should it carry a Fixes: tag,
and possibly a stable Cc?

Before this patch, every call site changed here sent
br_switchdev_mdb_notify(RTM_NEWMDB):

  - the IGMPv3/MLDv2 changed path
  - (S, G) block/unblock
  - port group expiry
  - netlink replace
  - host join replace

Could the tag name the commits that started sending these events to
switchdev, such as the MDB replace support and the IGMPv3/MLDv2 source
and filter mode notifications?

> diff --git a/net/bridge/br_mdb.c b/net/bridge/br_mdb.c
> index be65976c2f32f..783551842abec 100644
> --- a/net/bridge/br_mdb.c
> +++ b/net/bridge/br_mdb.c
> @@ -555,9 +555,13 @@ void br_mdb_notify(struct net_device *dev,
>  	__br_mdb_notify(dev, mp, pg, type, true);
>  }
>  
> -void br_mdb_flag_change_notify(struct net_device *dev,
> -			       struct net_bridge_mdb_entry *mp,
> -			       struct net_bridge_port_group *pg)
> +/* Switchdev learns only that the host or a port joins or leaves a group, so
> + * that its additions and deletions pair up: its MDB object has the MAC address
> + * and the VID only. Other changes of an entry go to user space alone.
> + */
> +void br_mdb_change_notify(struct net_device *dev,
> +			  struct net_bridge_mdb_entry *mp,
> +			  struct net_bridge_port_group *pg)

[Severity: High]
Do host MDB additions and deletions really pair up after this change?

An (S, G) entry can inherit host_joined from its (*, G) entry. None of
the paths that set or clear the inherited flag notify switchdev:

net/bridge/br_multicast.c:br_multicast_sg_host_state() {
    ...
	sg_mp = br_mdb_ip_get(star_mp->br, &sg->key.addr);
	if (!sg_mp)
		return;
	sg_mp->host_joined = true;
}

net/bridge/br_multicast.c:br_multicast_star_g_host_state() {
    ...
			sg_mp->host_joined = star_mp->host_joined;
    ...
}

br_multicast_sg_del_exclude_ports() also sets sgmp->host_joined = false
without notifying.

br_switchdev_mdb_populate() drops the source. So any HOST_MDB event for an
(S, G) entry carries the same MAC/VID as the (*, G) host entry.

Some paths send a deletion that has no matching addition. The "Groups
with sources cannot be manually host joined" check is only in
br_mdb_add(). For a request like "bridge mdb del dev br0 port br0 grp G
src S", __br_mdb_del() acts on the inherited flag:

net/bridge/br_mdb.c:__br_mdb_del() {
    ...
	if (entry->ifindex == mp->br->dev->ifindex && mp->host_joined) {
		br_multicast_host_leave(mp, false);
		err = 0;
		br_mdb_notify(br->dev, mp, NULL, RTM_DELMDB);
    ...
}

Won't this drop the CPU port entry that DSA added once for the (*, G)
host join, while (*, G) is still host joined? A later host join of (*, G)
sends nothing, because host_joined is already set. So the entry is not
restored.

br_mdb_flush_host() looks affected in the same way.
br_multicast_new_group() adds entries with hlist_add_head_rcu(), so the
(S, G) entries created after their (*, G) are walked first. They still
carry the inherited flag, and each br_multicast_host_leave(mp, true) on
them sends one more deletion for the shared MAC/VID.

In the other direction, some additions are never deleted.
br_switchdev_mdb_replay() queues a HOST_MDB for every entry with
host_joined set:

net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
    ...
		if (mp->host_joined) {
			err = br_switchdev_mdb_queue_one(&mdb_list, dev, action,
							 SWITCHDEV_OBJ_ID_HOST_MDB,
							 mp, br_dev);
    ...
}

With N installed (S, G) entries, a replay adds the same MAC/VID 1+N times.
At runtime the (*, G) host leave sends one deletion.
br_multicast_star_g_host_state() then clears the (S, G) flags without
notifying, so N references stay on the CPU port.

This is the same "an entry added more often than deleted stays there for
good" symptom the commit message sets out to fix. The later patches in
the series do not touch this (S, G) host_joined handling. The later patch
"net: dsa: count the MDB entries of user ports" also seems to depend on
complete pairing.

Should the inherited (S, G) host_joined state be kept out of switchdev
notifications and the replay?

>  {
>  	__br_mdb_notify(dev, mp, pg, RTM_NEWMDB, false);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-mdb-pair-v1-0-eb19e70f21de%40wizle.tech
