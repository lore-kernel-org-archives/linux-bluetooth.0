Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743711;
	b=mwjoKyvgIVv4k2bc+Kvcqahyx/hCUuddpiad7umjPhlr/Lq99ogXC9cZDPIXv/Gc3ZKz
	 a7caAFvOzAVbcugv20eQjfnfqc3+hwhl7+w8zptHywHu469NjwlQuunD7MW5WahKIzhUO
	 mOZO2D673+x6JkrK8GnovQxs/9R3JZr8jDC8VjS0nKkSnMPnCZGJvydmCSMsz80ofZNrX
	 zAPXATTUw6+gp3CH87ouf1ubZNmhICJIYukpzHAls7jCw63S0eK5AFDv2oOVGtVm4+/Fp
	 y4IRAXu+l3XX/0XGRyF3SoxaGB/MkbN5Gsd0yoJQ6THORgwsYILc+YQREww5o3HnqRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=bckt/2lVuOIGvKDUFLdcvE0sE0N6Kjh6WYC6RLv5gTY=;
	b=IL9lKid1aENfZaUUngUhuJ5kUMxvbXL2eY7DIh9iiEYy3/Sjlr8atZoRJ7J33oyAZ1Yv
	 INQAbHp/+fhrHzlTKeBXHsCz7D6d/n4SRSI4kC1JTqC05oRge2YNGsV8XigaDnguu8eYg
	 8NEw94o02O8ZlSyieZ9Sb57AWAFtN9QXFKXNBSr65QoiXmWN2+mX0fzCs5X3dwqlmRvYL
	 dnFaxJAooCR1hvCHp7oeJiLbPW2UXhccOgsYEJZv7pj+cZd3IxcgSvhKI2ztFgKZLOdFy
	 dx+HXx8xWv+7I1u9P/N2pNlSr7Qpby5PCpcz9fMrpbnB+PJyMQzzb9MFMCO1gEzZozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db7MMRoO;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7D4606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 19:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=db7MMRoO
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3975862f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743709; x=1799348509; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bckt/2lVuOIGvKDUFLdcvE0sE0N6Kjh6WYC6RLv5gTY=;
        b=db7MMRoOID3s1710l5bPj1qM/ZLcUpVj2StmBaFl5YPxtuf4VMonilpgWyvC4eYkj1
         gBLFWduqhReXy32Dp26mPaMfzR14mnVebRk2QPMVQav7hoWkNTwvS9noQej/pnSozVIi
         N2BL6TNUqPE1an413p/PlmmXaKwnP8UzU6Ff/j3rYQvOMgmjRnBHEZTQ+oWO9C4oQYES
         RH4aOJHPTjEq5sSrSTLjEKSzsuc9FW7JiERXSWFMgUPM2BpNDFWI4GUdoTZxJHM6VnOm
         3Icbv+F7ZyUslTqzhBgXLVaBpyYelwKxue7688N1jBbhrx5+z459EZ0fSkMmgoTy8tGI
         f3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743709; x=1799348509;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bckt/2lVuOIGvKDUFLdcvE0sE0N6Kjh6WYC6RLv5gTY=;
        b=SIamFgUPOJ5TI6oJxv0PYim7m9KpJ/LH0MoRwO6cXpJWoY9ybGQBbRLDPhNMrDBjdj
         Sh7ZCu7cUt9wAnFgTaZ7+KbGNoK1Qirbde8V9BTr6njeVC4rjANLZjgr2Es80qzYpEgi
         tCd/vfyjJVvBWZKkDQF6ZbKHEjwKCtPyu775pa8X7SqW1fmzATDz8wlQpJzwxVqu3D0V
         8KdTFC9ZoKrGvfqBcnwkk9lpwQ2sMWQ9DLVlx36pggQZ4djFu5Fd/hIkuxJLq8eRq8GL
         cfHTopJjcEsg9HNH+Y/Tt7wqDoGnOQV8HPbl9dBzkYw+B6JSmOssiJAbSm4c583YvDPg
         ruFw==
X-Gm-Message-State: AB4q+uGZSKZ0QDIP/dyJKQUoMuRCjHdd2bckXbnt+LRvGm4fZpMuOm4g
	J7TryHdizpU52TQIo0HmkQKG0U2B1iar260bBdQ+bvNMZ63uDK3Tb7BVRdFztl6F
X-Gm-Gg: AZFdTZfeSL9jQ2Fu6/ZZ3ypzbW/FFxknBLjt/uD8naJAIwDJIHRlp+64KrI2Kb7b00N
	paUQugNRAUG/tW4ubcwo/bBy33p0/xp+jViknsGztWHgvLYM3sYxWkDdk/G9c288VfJz6M9xL4v
	7sJLIhfj9LDUefPW1OymmlgMvX8Fa/EJQBRNoN2ooj7+xitaMRIFojx6fcVqjGBcGYWPBDKP0d3
	csRTbFzd+UXzAvJ0/CZLHT7Ut8cUD1vZH0WgI+q7AfvxBYOZBxTp20UZ52Qux2ImA2kYvAfmSkQ
	pbWux280afOHXnJxn8agFX3scu430hZoPiFr61FzhUdZV59Nsz8uvtLAp+vectbYx/hjeXTmcT9
	qgPTZMm1esBWVQLhs1kb8OkFxFjAea6O0i9Pr3decPdsY+jHXDW9LRiEzBowAVmXrFjCPfMtAHO
	VY/XzfRcKGV8NYnP3nWbboIe31Q9IhU3mj3f+TEGj9+DOwZeftweOUzl7QbBgKqaxRVLgDvsQak
	CaOZteSq7/xSTFnuuqbLKfdW3dxTzm238Vzmq0qIkjaCI0wBUPp1XAWMXl9cA5kWgnCdtgAuzZG
	h0+kB+6gpfR9Z/Zkv9bAE9qb5JqoZSXXOREMF83UyaJRY4ZeO1GCSmJldaP/rssLwx9l+0YgUUJ
	EW2XmEqGtfSDznLSZ1qa86vikZH03jfeU+NDGieWWEr06
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4effbcc8e12mr33447784f8f.17.1798743709554;
        Thu, 31 Dec 2026 11:01:49 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm13269380f8f.57.2026.12.31.11.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:01:49 -0800 (PST)
Message-ID: <faad1c65cdc1e8b2f1bd64a1c86de683a4f8556a.camel@gmail.com>
Subject: Re: [BUG] Bluetooth: Command Complete of another command ends a
 pending hci_cmd_sync wait
From: Andrea Mastellone <artu72@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann
	 <marcel@holtmann.org>, Lee Jones <lee@kernel.org>, Pavel Shpakovskiy
	 <pashpakovskii@salutedevices.com>
Date: Thu, 31 Dec 2026 20:01:48 +0100
In-Reply-To: <6530efe818eb4ebbd3b50ef77615373e73862a3c.camel@gmail.com>
References: <6530efe818eb4ebbd3b50ef77615373e73862a3c.camel@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In-Reply-To: <6530efe818eb4ebbd3b50ef77615373e73862a3c.camel@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Marcel Holtmann <marcel@holtmann.org>,
    Lee Jones <lee@kernel.org>,
    Pavel Shpakovskiy <pashpakovskii@salutedevices.com>
Subject: Re: [BUG] Bluetooth: Command Complete of another command ends
 a pending hci_cmd_sync wait

Hi,

This looks fixed by a2de9855e7e0 ("Bluetooth: hci_event: keep
unrelated replies from waking event waiters", Pavel Shpakovskiy),
now in mainline. I applied it to 7.3.11 (only offsets) on top of the
same module as in my report and ran the reproducer again: an old
version of our helper that sends LE Set Host Channel Classification
as a raw command at every new connection, a power off/on every 7 s
or so, two hearing devices reconnecting together, and kprobes on
hci_cmd_sync_complete() and hci_conn_timeout().

Without the patch, 8 cycles: 50 Command Complete events of commands
sent outside hci_cmd_sync (34 raw, 16 Write Authenticated Payload
Timeout from hci_encrypt_change_evt()), 26 of them while LE Read
Remote Used Features, LE Extended Create Connection or Disconnect
was waiting for its event. 10 of those ended the wait and the new
connection was dropped at once (7 still connecting, 3 in
BT_CONFIG).

With the patch, 20 cycles: 80 such events (40 raw, 40 Write
Authenticated Payload Timeout), 59 of them during a wait, no
connection dropped, and both devices connected and encrypted after
every cycle.

The Write Authenticated Payload Timeout case needs nothing from user
space: it happens whenever the encryption of one device completes
while the connection of the other is being set up, as with a pair of
hearing devices. So it may be worth having in stable.

Thanks,

Andrea
