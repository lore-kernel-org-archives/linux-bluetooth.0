Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930902;
	b=pVlUgcypEmAORih6d94WS8pEj9CGjExh67U0iNtT4/6Ff9fq5yW2A5aQjbo75MQzbqg4
	 GFigEjoRwYYh8h2fDk2O4U/zMFwE1M7zA3xbcBVDnoXO/ubmIMEf0ppmQxR0GC9iIIXqU
	 7nPVjBr3pP37htK0huDFi8GQMLn5nJ6HjRwOIdqucIcWPEjpzDbrkPdFcb+DsNUAkivJX
	 M9l2m9iv/OaS85m6OfFKn1LRW/fFd0+DQy7dyBl18KxO3TVb7PRkpl74kZ77GbaaoYnZd
	 BGwo4Jzn/prqszNi0WICCHrPFDA5qEHyZydiYtqEAv/gt5ocqdn9uPFBII0lGhsSXAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:From:Content-Language:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=qb2N3CMH12GdlQ5OuNdKITwx7NEY4o+WoKiymEaen90=;
	b=2mgZRPJKWVspOg7kJuePgBg9p0kha80x6BKQYiVRPP8/Kqlo+I5myFHvU0ETB7Y8BfE7
	 HDSjcHQFavUnfJRGWFTF3mLrk9rlpZ0K+HuouI7+3mfw5JvWe1ZrzQn+7emhXr4yuJeHv
	 FsiC1mWJkoWrR2l4FQ75sY8unc5UAhRSi287a7hpi1wm2WCcNq7SSLL6ikjaQMilcvE3V
	 vv8PZ+TMKnWvMSV6HEG0FlwG2PAa2Vz8LM2ISGefQea9D+8ie7QHrsPLHD8WaoxZRetjr
	 a/FHTfBABepiEzmXmT5gQqci6gb5xHvP+ERzzHemcB2Q0cyU3X5BzwD5Kq34+twyaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lSDb2UR1;
	arc=none smtp.remote-ip=188.68.63.170
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318F8606A333;
	Tue, 22 Dec 2026 09:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lSDb2UR1
Received: from mors-relay8203.netcup.net (localhost [127.0.0.1])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jtqG53X2Sz8nb5;
	Tue, 22 Dec 2026 09:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797930893;
	bh=uOpKdqmhev6eNSBF5WljO33+lcdSN+AlnW3/2TwBNvI=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To:From;
	b=lSDb2UR18EpfqtNHX4Vbc1ee3cO5SXUb912EeWOL7cRyObaAslBHwHIHX0bLm8/kt
	 nBK53ujJEJdaGNnpz45iWvvLd+eixZZFQ2cJxy6IUTrDx0zICgrQDK4WtNYFPA6y1g
	 XoiBSKkW/qEFvEnIOayV1wsaaBmfj8pGzkR5MQDPY+3r/3Yo8rNlZEiFWM1PT/6qZN
	 ho09zdrY8bWxX12RIFh9jRCQuW2dpj0LTA6L8XkSM7W++v+B4NDP+xAwC23uy5jCyx
	 2q5BuxwilmeTVmV30yA0gvtx3v/ild6453wM+Z4YfsqFMtdvGeT7GxX5IZRY+5Fqet
	 8hIpvhpGAsE8w==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jtqG52pyhz8nZx;
	Tue, 22 Dec 2026 09:14:53 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jtqG435T2z8vLH;
	Tue, 22 Dec 2026 10:14:52 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 8B3FC5F783;
	Tue, 22 Dec 2026 10:14:51 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <b5513920-cda5-4b8b-998f-a35bbd750ec3@leemhuis.info>
Date: Tue, 22 Dec 2026 10:14:50 +0100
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
To: Domenico Suppa <domenicosuppa@gmail.com>, regressions@lists.linux.dev
References: 
 <CADP5X9+SK=hJjUiV3yyRqpHqRT1GKPpGC2BBRGO+Hs+rULD0eQ@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
In-Reply-To: 
 <CADP5X9+SK=hJjUiV3yyRqpHqRT1GKPpGC2BBRGO+Hs+rULD0eQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179793089190.2310534.5487062606817253462@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 8B3FC5F783
X-Rspamd-Action: no action
X-NC-CID: UjdAV08+ZF7xNb6a+QPsV2WYF2SATdj1A7o/jLa7/XTdM37ifao=

Hi!

On 20.12.26 19:39, Domenico Suppa wrote:
> 
> I'm reporting a Bluetooth regression between 6.18.68 and 6.18.69 that
> affects multiple machines, not just a single model.
> 
> On all affected systems, the Intel integrated Bluetooth adapter
> (btintel/btusb path) stops working after upgrading from 6.18.68 to
> 6.18.69. A USB Bluetooth dongle works fine on the same 6.18.69 kernel,
> so the issue is specific to the Intel integrated path.
> 
> Affected systems (Intel Bluetooth, btintel/btusb): Lenovo ThinkPad 11e
> Yoga Gen 6 (20SES06500), Intel Wireless-AC 9260 (USB ID 8087:0025),
> Slackware64 15.0. Other Intel Bluetooth machines are affected as well.

Thx for the report. I'm not aware of problems that were introduced in
that range, but that doesn't have to mean anything, because it's hard to
keep an overview of all the regressions.

Anyway: nobody yet came around with an idea what's wrong, so unless that
changes, please:

- recheck the latest 6.18.y release
- check if 7.4 is affected as well
- bisect as described in
https://docs.kernel.org/admin-guide/verify-bugs-and-bisect-regressions.html

Ciao, Thorsten

> Symptoms on 6.18.69 (reproduced on all affected machines):
> - hciconfig shows hci0 UP RUNNING, but "Can't read local name on hci0:
>   Connection timed out (110)"
> - bluetoothctl list is empty
> - bluetoothctl show: "No default controller available"
> - dmesg shows firmware loaded successfully (e.g. intel/ibt-18-16-1.sfi,
>   "Firmware revision 0.1 build 201 week 12 2024") but the line
>   "Bluetooth: MGMT ver 1.23" that appears on 6.18.68 is MISSING
> 
> On 6.18.68, the same hardware shows:
> - hciconfig: UP RUNNING PSCAN
> - bluetoothctl list: Controller <BD_ADDR> [default]
> - dmesg: "Bluetooth: MGMT ver 1.23" present
> - Bluetooth mouse/peripherals work
> 
> The rfkill state is identical on both kernels (tpacpi_bluetooth_sw
> Hard blocked: yes, hci0 Hard blocked: no) — this is normal for the
> ThinkPad model per ArchWiki and not the cause.
> 
> Full diagnostic reports for both kernels are attached
> (bt_diag_6.18.68.txt and bt_diag_6.18.69.txt), collected on the
> ThinkPad 11e Yoga Gen 6.
> 
> The key difference appears to be the missing MGMT initialization on
> 6.18.69, suggesting the controller is loaded but not registered with
> the management interface. Since this affects multiple Intel Bluetooth
> machines, it looks like a regression in the btintel/btusb path rather
> than a platform-specific issue.
> 
> Please let me know if you need additional information or tests.
> 
> Regards,
> Domenico

