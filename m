Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931381;
	b=lMaCPstqQDEXR/hyb6mUr/Hz7WUBhoMmr/rcjBrGrDUN+/EalCfcCbNmE6hagsorqrUS
	 8G6O8SkAyBze3wa7cSl8MCwVB8HUS9JUnjkS1TFrWp4ksUpP67vRV53ZWAPJ3r2yD70r6
	 zkbYE/7wjF0nYTCcp7Ndq4Oab7heyNY+v5jyyK1JhIczAnyfbUC2LUMEOaI2G/WCnA1u7
	 JeN5IGbm3h2EIxc3LEhzdNOswrEPcqUxmIiDDqZSSwhr65xo2ssOe9seVBhUHz/tnPLXq
	 szFZ7Wiy0Qzf5X+v9/Q8G9GX3qGnh0MUJHNp0G2mEJnNNKHoGHh0RloYAKs7OgMBimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=l/BgpefsO+TgvF0Ya9ve63KuSPiYOJRtjZF7uaSFpLE=;
	b=cdRw0uOJx35bIHsagxLTt8Gr3mJZrVho6L6r3tDIzfATBh7PQojqgpeS2bPRP4/mMvr2
	 fKznQU7PR8qQp6xHYg7pJuEBFbFdydKK9dDRvjdQdasCpXSOmuySd07KSysdwB230HoUw
	 Ol+eYwhPVf3E+671vUdzxoDDMeovpg2kyHP3bHynv9tkqVNRdgvCQ5C3eCgKWET9bqkfC
	 4gFKxldtwZ7LQ6JwzYGeTSnCUZZS96H7SnVLehTiEQ2F/DmLGK2CXsL8Cf0Dty9iKUhcU
	 NPMOvVoZIl9/JG9dTRR8WteWcGZ/rQRzGaV/oFE2enulcI5CPoJl8yOyG/j2Z/c2g8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=ADr4PBTn;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD08606A31A;
	Tue, 22 Dec 2026 09:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=ADr4PBTn
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jtqRD31Dbz4Kj0;
	Tue, 22 Dec 2026 10:22:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797931368;
	bh=/nuNU21AhkvfQ+9/uR5JHHgILgqGYrJTkyl5TOPyy70=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ADr4PBTnpozUw9UaoPM373qO5pespSiop71dtMmohPHZwWO7XEmLqmlezvvsHN7/x
	 eyIqVWauJq/lMGGIyp78bE3iMAGyo6jfvHwEMyZZKGZtfZB37Y8FJLRUoWeTkZq4xc
	 1n7s7WVHXfFyDpenKQlmX40qc21Y6F2T/8WErBvmyIqS3TxjskczJ70shEDI71b6wi
	 i9eaxqoy2qffuDMLZB/ScT5cOW0hs5D/vFKPiWLrJgKVXQVvKYz3Okzjmdvzue5wqS
	 y2QTbyq5lZ/KzrSjHRZO2FSWwYVbxoqeYge+LgJ59ajV2IVuLBDaYz8upWNFq+ynbo
	 GcQINX9fvKgfQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jtqRD2J2Yz4Khl;
	Tue, 22 Dec 2026 10:22:48 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jtqRC6HLGz8sgW;
	Tue, 22 Dec 2026 10:22:47 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 0DD0A5F783;
	Tue, 22 Dec 2026 10:22:47 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <4a1cfffe-5646-4abe-a685-f74582289fe8@leemhuis.info>
Date: Tue, 22 Dec 2026 10:22:46 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_Regression=3A_Bluetooth_Intel_=28btintel/btusb=29_b?=
 =?UTF-8?Q?roken_on_6=2E18=2E69_=E2=80=94_hci0_UP_but_no_MGMT=2C_bluetoothct?=
 =?UTF-8?Q?l_list_empty_=28multiple_machines=29?=
To: Domenico Suppa <domenicosuppa@gmail.com>
Cc: regressions@lists.linux.dev, stable@vger.kernel.org,
 linux-bluetooth@vger.kernel.org
References: 
 <CADP5X9+SK=hJjUiV3yyRqpHqRT1GKPpGC2BBRGO+Hs+rULD0eQ@mail.gmail.com>
 <b5513920-cda5-4b8b-998f-a35bbd750ec3@leemhuis.info>
 <CADP5X9JUzpAN3BCJ5z_EpCH6XBgmVoxv0M4VMxXOE1cNLZ+9jA@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CADP5X9JUzpAN3BCJ5z_EpCH6XBgmVoxv0M4VMxXOE1cNLZ+9jA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179793136734.2341275.16096745435341727849@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 0DD0A5F783
X-Rspamd-Action: no action
X-NC-CID: KguS9Szmzt3QgmCI7Dv/JCJiaDLUHojfDJVqZ4gt4koRM39p0v8=

On 22.12.26 10:17, Domenico Suppa wrote:
> Thank you. It now (ver. 6.18.70) works fine.

k, great; next time you report a bug please write a follow-up (e.g. a
reply to self) right when things are starting to work again.

Ciao, Thorsten

> Il mar 22 dic 2026, 10:14 Thorsten Leemhuis <regressions@leemhuis.info
> <mailto:regressions@leemhuis.info>> ha scritto:
> 
>     Hi!
> 
>     On 20.12.26 19:39, Domenico Suppa wrote:
>     >
>     > I'm reporting a Bluetooth regression between 6.18.68 and 6.18.69 that
>     > affects multiple machines, not just a single model.
>     >
>     > On all affected systems, the Intel integrated Bluetooth adapter
>     > (btintel/btusb path) stops working after upgrading from 6.18.68 to
>     > 6.18.69. A USB Bluetooth dongle works fine on the same 6.18.69 kernel,
>     > so the issue is specific to the Intel integrated path.
>     >
>     > Affected systems (Intel Bluetooth, btintel/btusb): Lenovo ThinkPad 11e
>     > Yoga Gen 6 (20SES06500), Intel Wireless-AC 9260 (USB ID 8087:0025),
>     > Slackware64 15.0. Other Intel Bluetooth machines are affected as well.
> 
>     Thx for the report. I'm not aware of problems that were introduced in
>     that range, but that doesn't have to mean anything, because it's hard to
>     keep an overview of all the regressions.
> 
>     Anyway: nobody yet came around with an idea what's wrong, so unless that
>     changes, please:
> 
>     - recheck the latest 6.18.y release
>     - check if 7.4 is affected as well
>     - bisect as described in
>     https://docs.kernel.org/admin-guide/verify-bugs-and-bisect-
>     regressions.html <https://docs.kernel.org/admin-guide/verify-bugs-
>     and-bisect-regressions.html>
> 
>     Ciao, Thorsten
> 
>     > Symptoms on 6.18.69 (reproduced on all affected machines):
>     > - hciconfig shows hci0 UP RUNNING, but "Can't read local name on hci0:
>     >   Connection timed out (110)"
>     > - bluetoothctl list is empty
>     > - bluetoothctl show: "No default controller available"
>     > - dmesg shows firmware loaded successfully (e.g. intel/
>     ibt-18-16-1.sfi,
>     >   "Firmware revision 0.1 build 201 week 12 2024") but the line
>     >   "Bluetooth: MGMT ver 1.23" that appears on 6.18.68 is MISSING
>     >
>     > On 6.18.68, the same hardware shows:
>     > - hciconfig: UP RUNNING PSCAN
>     > - bluetoothctl list: Controller <BD_ADDR> [default]
>     > - dmesg: "Bluetooth: MGMT ver 1.23" present
>     > - Bluetooth mouse/peripherals work
>     >
>     > The rfkill state is identical on both kernels (tpacpi_bluetooth_sw
>     > Hard blocked: yes, hci0 Hard blocked: no) — this is normal for the
>     > ThinkPad model per ArchWiki and not the cause.
>     >
>     > Full diagnostic reports for both kernels are attached
>     > (bt_diag_6.18.68.txt and bt_diag_6.18.69.txt), collected on the
>     > ThinkPad 11e Yoga Gen 6.
>     >
>     > The key difference appears to be the missing MGMT initialization on
>     > 6.18.69, suggesting the controller is loaded but not registered with
>     > the management interface. Since this affects multiple Intel Bluetooth
>     > machines, it looks like a regression in the btintel/btusb path rather
>     > than a platform-specific issue.
>     >
>     > Please let me know if you need additional information or tests.
>     >
>     > Regards,
>     > Domenico
> 

