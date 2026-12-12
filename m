Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087781;
	b=bSFyMOQPWEeeZ1ackIMgo9GT0mc7fWTwY4ly47LVOvhogb9OJ5PLr5zmkZ9Dxpc/mWfB
	 rDzG3hfPKv114qWP7ucllAKhUd602+ADge3jkJYiWsgAnMvwivnC28h//YnUkjF4rjQyk
	 uj4rAGqFpeJKxp46HeuDHqJrChtzjJWOTcYblqymw7JedB98H1FIalM90QegLsDVhymGu
	 6+8UiTevxYYvPywV/0JyhRCLuP6jfoRSzwtuMrlFy4EsjRpGU3TOO6kuKNbDb8sJML6PW
	 5NR/vSW6/fWVT+8k0jQaKsWcSsuYZGDJo4NYxXyp5TAuXqFwH9YpNxolj+BPUD92wJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=xqLoIQ0eUWNDSxxYlG/o6B2XrEpaQCLTGyKaiNOsQe4=;
	b=Kl1/g492dKyf5kq+mCvVkM5gFIboD1AMfO83RNAc1fvovvIZ/f+RY8V8jUby8r7ELy41
	 agpkXAVMmJmyTIzUMC7DRz2c9bH2+wNaQvu+La/1pELfLPSuBSUfLkT1OLFZ07VTvu9uJ
	 uka3v412w5hsZ4k180DUvl4F7LegsgG77+hTDlG97cCh/YPW1F3pmdozATmmKpfbcBFZI
	 Vj2CmQA79f5gmnztCfH6ycwVcllKEBk4LcldkoAroWlgEA7q3vaQp4FkMI3aRQ6jmcIrV
	 obBlkODoZyFevLZ4ccMuKVvzXPP+sPWxrjXkxjQmMyT+AqGwaBy6K0gv3iRwaIT8MNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHrld3gb;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB678606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 15:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB678606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHrld3gb
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36889656so2466595e9.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 07:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087779; x=1797692579; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xqLoIQ0eUWNDSxxYlG/o6B2XrEpaQCLTGyKaiNOsQe4=;
        b=sHrld3gbmUXY07oNODFIzaGxeFCjhgkVBg0jN3ifnFRsdPW6K+U4RXXiPreR6iOpDH
         J3fH3AJ+ho5NThnFOkCwevMKEDsE+vE9Md0R2QdCEQh+KCHAZ6+/QifD2E0QeVJWJ+8T
         ZAJ9pP9irKz0fITAphN6zDZQqX3PKcjAS47Ga+mur4ZqXpBm8+wlD69WSbf0rLh3CaL1
         bJnIZIYypy/nva+tm6JXbGWhWX0yPg3o7CboAOLV4F4GKdn5Bo6jLkFj+dSfW7Eb1byy
         F0eq8ODyuBTnohoWLDFz7ulLenFeweGN0RW82zgHA0Lhau7n150zzusgjG8uaEEkSNws
         uROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087779; x=1797692579;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqLoIQ0eUWNDSxxYlG/o6B2XrEpaQCLTGyKaiNOsQe4=;
        b=SwWtriZiQ/Bp9LnHAjYvgErNrJeuNYnsaAGtSSwSgb/YY9hYWoep3iPXOjCphIhFq8
         uskAfiObEjWF+rKj0OYO9BsfLnwydsQ7Ul2B6db0Cr8WVqUIYRkOX/0o9KrkekD7Ryib
         L2TGMcqWHP1N/ZRG/UycGIVvB5+buSSHyPI3Gx06/X1SBP9bybPwAifo+HuSGzTozoLT
         znJdoC9CwmrcEpPjcJaWxpjww3vkX/IK7Bght6N//TLJxDeD8ihn/CCKksDNaPy4NW5u
         YYxRERpVsiS57xGIJWrF/kx1DlI2KY9GrgNloIF/gaiep0VBOXVmwnvQcNlIyYFvRSS/
         W6Vw==
X-Forwarded-Encrypted: i=1; AL+hErGif8ieqwAKk7t+sxUI3xiOxoECamcEEfPswapbw/HoToR3Q+TvJOyGzb5hb/3zITmNHQei4mVENRsJotLcS5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WotccPLe2e+fP7lCVl08RDBJ80BSeqHieSEqzySu8xvQGG08J
	UsQ4bCc2D62KjZL+2E1tCXkgpQxxD8TTJSJEzyFjMKGu+Vmq5hfWaou4
X-Gm-Gg: AZFdTZeH5xsv59xR3izpakZn5F3x9PUZVL7nSzTYq+XlwArxmFpqDyfzK0uW1lYLcbG
	hwRGGqcBa5ojn5lhB/GDIZqszUQEyq6Zh7MtmP+yAda9nW//UopN33Rr1gOUillu4RYcuzEE8lC
	DsdLgvaoUM/FAPPaWGa9WlJ4ZELIcmI3lSy8VU78h0xorSLq+aw8ZigLgBefuuvEl2ATT3/YpSp
	ZprhLxuYVwAKk9ggydsU4KoRR60HJcYxuOsYGj3UlFqzJJULbx0Gu+PVPjJ5WxHHbbJ+PN5JGeW
	kGLg3R+6MuRHutM3LqDyo/1MeRN8oGdqgSy8LL0vLSh8KxbppDZe50n5E4kUsSxvgwIyDR8Pb4C
	QrvhYlOJU3m1TM+6xAnmU+1y5E7swHXWOOJIBRzHuGNNBkxiUcFrbgF8qeBvFrpX+RfO1qRoTPR
	YInhKBBTpBSdz/U3LlAZQQDpchI5n8Oz1BLErpvoQo1fLt40YwSBXsfo9etg+Ij9feDhmNnQzpq
	BQxEsJZB+41muglGmLmCqaSBFVDp+juhbSATEX40FDHE7TEVpWih6OtKXbmdw9bN30adMy22aEF
	re2iIqRihylBtAmZZsjEta13SvBhVGrV/NTgVHCSlwUx+DEyajVRx0qfURtWFN1mOGOIm/mPull
	h5brV9sHP25jbwkMGiEPKO7AwDbvRjmtEeUoUAMvk5T+L
X-Received: by 2002:a05:600c:1d88:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bc368b8e03mr27334305e9.20.1797087778768;
        Sat, 12 Dec 2026 07:02:58 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a13bsm12202613f8f.23.2026.12.12.07.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:02:58 -0800 (PST)
Message-ID: <8165a40a2a2b118a5e2fefaa874d4df27bae3d0d.camel@gmail.com>
Subject: Re: [RFC PATCH BlueZ v2 0/2] Prepare ASHA connection parameters
 before audio
From: Andrea Mastellone <artu72@gmail.com>
To: Kyle Pepper <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Sat, 12 Dec 2026 16:02:57 +0100
In-Reply-To: <c8445e62b121825ce8b051378453b14d4ecf90af.camel@gmail.com>
References: <20261211062837.22768-1-cochcoder@proton.me>
		 <cover.1797037665.git.cochcoder@proton.me>
	 <c8445e62b121825ce8b051378453b14d4ecf90af.camel@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Kyle,

A correction to my last mail, and data from normal use that matter
more than the power cycles.

The kernel stores the parameters from both sides. Load Connection
Parameters always updates the stored entry, and so does a peer's
L2CAP Connection Parameter Update Request once the controller has
completed the update (le_conn_update_sync() on 7.3.8). The next
connection is created with whichever came last. My devices send that
request a few seconds after every STOP, with 30 ms/latency 5/6 s. So
on the baseline the 1 s timeout from Acquire is used again only when
the link drops during a stream or right after it. In my runs the
power off came 5 s after the stream, before that request, which is
why cycles 2-4 started at 20 ms on the baseline too.

With patch 1 the same parameters are loaded at every attach. The
devices still ask for their own 2 to 3 s after connecting, but if
the link drops before that, the next connection gets the 1 s timeout
again. Near the edge of range this becomes a loop. With the series
installed I was away from the desk for a while, and in about 30
minutes, with no stream playing:

- 114 connections were created at 20 ms/latency 10/1 s, and 83 of
  them dropped with Connection Timeout within 5 s (median 3 s),
  mostly the N8 reconnecting every few seconds.
- 45 were created at 30 ms/latency 5/6 s, and none of them dropped
  within 5 s (median 9 s).
- When I came back, BlueZ showed the N7 as connected while the kernel
  had no connection to it, the state from my cmd_sync report. All
  that reconnecting gives the race more chances.

A short walk on the baseline afterwards: four connections, all
created at 30 ms/latency 5/6 s. Two lasted 20 and 99 s, the other
two are the ones still up after a clean reconnect on my return.
Neither absence was controlled, so take that comparison as a hint;
the split by creation parameters within the first one is the
stronger part.

So on these devices patch 1 costs something at the edge of range,
and I could not measure a benefit. On the baseline the same can
happen when the link drops during a stream, which I have not
measured. Both would go away if the parameters the device last asked
for were loaded back at disconnect, as I asked before, or if the
streaming interval were requested without becoming the parameters
for the next connection, if mgmt allows that.

Thanks,

Andrea

> On Sat, 2026-12-12 at 03:51 +0000, Kyle Pepper wrote:
>=20
>=20
> Hi Kyle,
>=20
> I tested v2 on my pair: Nucleus 7 (left, no LE 2M) and Nucleus 8
> (right), Intel AX210, Linux 7.3.8 with the ident 0 fix and a 3.75 ms
> CE length, PipeWire 1.6.12 with the ASHA code of master.
>=20
> The baseline is BlueZ 5.88 with the ASHA commits from master up to
> your base (d3e258ce4 to 7eddaac98, plus ede096782, which 7eddaac98
> needs, and 4292e8c5b). Your two patches applied on top with one
> conflict, in asha_source_device_remove() against 4292e8c5b; I kept
> both calls. One difference from your setup: 7.3.8 sends
> MGMT_EV_CONN_SUBRATE only on a subrate change, so the interval STATUS
> is never sent here, with or without the series.
>=20
> Each run had four cycles: bluetoothctl power off/on, so that both
> devices attach again, then a wait of 5, 5, 5 and 75 s, then 30 s of
> speech, with btmon throughout. One run on the baseline, one with the
> series.
>=20
> Patch 1: the 20 ms/latency 10/1 s request goes out 0.7 to 1 s after
> the connection, together with the PHY request. In cycle 1 the links
> moved to 20 ms, but both devices asked for 30 ms/latency 5/6 s again
> 1.3 to 1.7 s later, so at stream start the Acquire update was a real
> change again. In cycles 2-4 no update went on air, because the links
> had been created at 20 ms already (see below). So with these devices
> the attach request has no lasting effect, as in Luiz's second point.
> It does no harm either.
>=20
> Patch 2: on the N7, LE Set PHY with only 2M for TX and RX gets an LE
> PHY Update Complete with status 0 and 1M/1M within 4 ms of the
> command. No error, and the link is fine, so the 2M-only preference
> is safe on a 1M-only device. The AX210 already moves the N8 to 2M by
> itself about 0.8 s after connecting, so the patch changes nothing
> there. With the series there is no PHY request on the CoC at START.
>=20
> Starts: the baseline had 4/4 clean starts, with no expired packets in
> the first second. With the series 3/4 were clean, and in cycle 3 only
> the left side played. That was not your patches but the kernel issue
> I reported here:
>=20
> https://lore.kernel.org/linux-bluetooth/6530efe818eb4ebbd3b50ef77615373e7=
3862a3c.camel@gmail.com/
>=20
> The Command Complete for the N7's Write Authenticated Payload Timeout
> (sent from hci_encrypt_change_evt) ended the pending wait for the
> N8's LE Extended Create Connection. The kernel sent LE Create
> Connection Cancel, the controller completed the connection anyway and
> answered Command Disallowed, and the kernel dropped the handle. The
> link stayed up in the controller, BlueZ never saw the N8 connected,
> and PipeWire played to the N7 only. No raw HCI commands were sent
> from userspace this time. Since one side can stay silent in your runs
> too, it may be worth looking in your captures for a Create Connection
> Cancel answered with Command Disallowed.
>=20
> One more thing, seen in both runs. The Load Connection Parameters
> that BlueZ sends at Acquire (20 ms, latency 10, 1 s supervision
> timeout) stays in the kernel and is used to create the next
> connection. In cycles 2-4 of both runs, all six first connections
> after power on dropped about 1.1 s later with Connection Timeout
> during encryption (Encryption Change status 0x08), and were created
> again at once. In cycle 1 the links were created at 30 ms/latency
> 5/6 s, and none dropped. I have only seen this after power off/on so
> far, and I have not looked at why the devices go quiet right after
> connecting, but a 1 s timeout leaves no room for it. The two devices
> then reconnect together, which is where the race above hit. Patch 1
> loads the same parameters at attach, so they would apply to the next
> connection even without a stream. Would it make sense to load the
> device's own parameters again after STOP or at disconnect, so that
> new connections are not created with the 1 s timeout?
>=20
> I can share the captures if they help.
>=20
> Thanks,
>=20
> Andrea
