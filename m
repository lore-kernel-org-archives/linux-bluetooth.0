Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796866617;
	b=eKRdh3Fif9daeGgppVdmkbRPk3lZP8qcdlEZVJ61gdvreK87DIi25OJlA6KIbIks7AaA
	 H41D/5IP/Sdde9cAT8/hvcaFcJa3C54wm4C3sDOJiADWfsiQG6GT1Di4tVDzIgtc5Y4SK
	 ASPnGhexEHUhpJ5zaHNjMSSlUSue59wCWrOZGgaUK+BMkiOKHZppzoMfub2Wk5PpxAk3E
	 zjsIRmMBnTchydp5yzyeHqLp5LoQ5T+NlAd2Bc1rOeqUGbpFytsh5+HN18IA9WtRshPrT
	 jd93gk4epL/ZjLlt6l8Q6D4mldVvzKFjwyEr+5lvi6JYxD0d5UHygnybeUdLqNdqUmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=fxisb968Z9vrRDDC0aKO/pcGAQcjCINJTjYYlZiQ+qU=;
	b=TIYM9bSmls5mP74v05NK6m3em78M0DVs68TybwsAAornCW2bAVJJwXn3fsxpFaLSLLgr
	 SzFkSFfnWRQ4sWPwfighETHDl5cHq/MOx52eoZs53Ag5qJOmGggyrXiqLzekKWBE4Hnp3
	 kNs2XMW59y6Hue2DjrzZpJ6B14hye4x9dUCtc943YL1Wvrj/dDWLdEKN1EzR59paHSRJE
	 4hrqSaWNEF1F3Z5tg19JDgtG5kcGeK2SApJjg4pBX/C1ElWZJpe5TN9ofDCsGHOKGP5zi
	 jGg/tUXc1xkreK0Hlf8PD5ubbC4JyuQv2q6DzDSBqdqA7/OtJVfVg8AAC5xC5F08svA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrI6DuKP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77D8606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 01:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77D8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrI6DuKP
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-847ac7ccd85so963280a34.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 17:36:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796866616; cv=none;
        d=google.com; s=arc-20260327;
        b=kaUIUQ/iWQfYi29PBiRzyQPIdxl2uGiCQPSL/9QIwHDd85DE1RbnlQmmpCSaIk9bCL
         XsPV7epTi0O6SWHmm+t5QZskW/Tslcg62cSC9M2FBjuNNmWz3mEEsY4RV0e0dx+OYUwV
         3f356We9LsD5/Kru/wvGFZPQqbPwCg/kxbsE6upul75q0vCsx+2ebq/RigMKbPrENRV7
         jzR7qj+RKGVaM8tBUvvySnB3yPfm2Z9D0NF+Kqp2JB61gTw8f4tFFyuHNj7WpESx/b6Q
         qn/cdjyw1QSgZi8IdCNG5bNu2Z+04+k99J68vGlM81Ic0BAu5knC/Xtm6iYXfkrDB8h4
         65Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fxisb968Z9vrRDDC0aKO/pcGAQcjCINJTjYYlZiQ+qU=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=ESRDAh02GBiVFDNrawT8uGXA39oVSMZSteTiTOHiooTkKpz0DzzICvXPmBZjptewQr
         Zcq0TC7fwCXyYfWiqOuhTG9fzVdpgCvYBmb7pVSqDJrB9qjGVoc0sraituHnIWwZ/DWj
         nbCWRiyOTRciVCrHisHprtiFCDCke95PzH6SPQ0NW/EwiIGiqBYU0PSJMC5+LP/Rhtte
         K9R2eIhksRpB4ENAsXJNaSeX9VM/03Czf7GEAMtAviWwQXUwwMkTpuLvl2MnHytqMC6k
         ofAfhW2dgIC4bJzvDPXamxH4uH7wxP1LaMcU6VL5HiS9d22En1Nur4xT3GM3p0jgHzH8
         DADA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796866616; x=1797471416; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fxisb968Z9vrRDDC0aKO/pcGAQcjCINJTjYYlZiQ+qU=;
        b=MrI6DuKPYXnyfvv05+RoKnEVzg7Xreko431xvhMIAeR1fSCzBYIDwYlH3U/CZsEwWR
         CRyTu4NcvzPMLGZaNNhDD5/i625YWBBK11h6x58mhJqZWeVSYmwLVFHjk0NKAeQXNgfJ
         Qzz+MTOSfElHrb1S9LsT9rZmT1wyQuUS1LoAcgrOw7RH3Cl45Xu4X8zLcsCIPWpAcvyo
         aJDVz6SbmB5yubUfx2a5/QXql2/D7azQsp4oUZfO3NNN3PFIc4m+rMrdCyIpBvAbKnJA
         Gxw/IqYI17FWvK4sNxrQcO1Ii3/woe8akOaeMSuZsQqDrZveSXCiCquEzuJwk2B3zeK7
         5WmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866616; x=1797471416;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxisb968Z9vrRDDC0aKO/pcGAQcjCINJTjYYlZiQ+qU=;
        b=QUvs/E09/R8VEqJoeALwXm7k0LP+HajJMIv3wywf+n+RoktT5ozXpihUac1zYH3o8o
         miXMr96BndxSJJc+YvMXAjcU5xYxbCBSnzMAg5/OdCnAHHQTmNG8AQpq1+U7GGIQxHqE
         C7nnPkbUdoppkqBOS5wi8MXdctUdyUccJj1LzyUEyuCoJkXBd/mWDs4qwQMcdrC9H8PL
         Kx41Yb7JxLX0MiA7HiYv62cnePor42aSosYL+FO9s7cnKi0XAcV0TPbIiDXtgCdb/8VA
         i+LA5wf+4ADt6dm8FC8ygQbCLRisy9OCJB5geCGJSik1pDOTsDiCQyqGfltYw3Qvd35q
         osbw==
X-Gm-Message-State: AB4q+uEVIynjKze382//dFi1U6ISlXFPor3+UOphjfhUH+YlbqYvSQM7
	3bZ2+MmcGNQfktJbpB/nbpLsbKnxPYLJ6RlGbNBzAWBJ+uCfN5B06im9pHmnYMPUh7qTUtstyZy
	gcMzqrGeCMbRSICQvL77S4IhCGqC6ydWU5TrX
X-Gm-Gg: AZFdTZfdZLyPm8qTFIAOsUH2l9xaopH32OlfV0jwbPCEGUJ7Rck0nrkjiH9atAtaJhs
	ClWnNosoS4DBKium4qll+OuwDulXJ9yESC2u6CntUxIMEjYsnmlVic18S2KQSAZ20qgXfdsyPwa
	R4sXV70Nbe1PrsFhcjxmHGHgKWlWoIsu3aU4qJjBd43ChdzR3mii37JE6KcsuwOVNUAuUrJVpza
	mFRrdfc09sZhWX3T/rexRkn4pZdKNiOqmrNoYdbu4Q0vecB40pqBn0SmE9iS7YmjB0kz73ZE2LI
	SCzaHnsziGSBHbAHkWIyxrlfBU9Rh4zGW2IftOsKRkGrDNyHw1QdcVwQAUE6F5zuEr4T/5FY2gq
	a+4hEpwu4K80JNnc1v9Yw/DBfbpF/WF57C2tZIwCVxszE0xB5TWnIOLHJ/XT1gSfB89lEfKAUlA
	cdJoZfA/lOqxOruumEFYOg40SJRtZIHPktwmwmw9KdOxaryYDgpFjyvQmNKvY=
X-Received: by 2002:a05:6808:1303:b0:540:5827:6d8c with SMTP id
 5614622812f47-57f93e39807mr4946938b6e.57.1796866615594; Wed, 09 Dec 2026
 17:36:55 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Shaya Klechevsky <shaya.klechevsky@gmail.com>
Date: Wed, 9 Dec 2026 20:36:28 -0500
X-Gm-Features: Aa3M54on_9uQi46bSesbzan69cOaV4cFa6S0ecs0jVPS54aQHJgKKH9heCj3bnI
Message-ID: <CAPpGUCoeAbaCa3MULR6c2hiHPYL0e_j5mSbtKB83ZWTxDqJ5xg@mail.gmail.com>
Subject: LE HID device cannot reconnect during discovery (directed advertising
 dropped, scanner uses random own address)
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

A bonded LE mouse can't reconnect to the host while a discovery round
is running, and with some discovery clients it stays locked out for as
long as the session lasts. As soon as the last session ends, it
reconnects within about a second. It's reproducible every time on this
setup.

Setup:
- Kernel 7.3.7 (Garuda/Arch), BlueZ 5.88
- Intel AX201 (USB 8087:0026), firmware 75-39.26 (build 82251,
timestamp 2026.39)
- `ll-privacy` shown in current settings; `KernelExperimental = true`
in main.conf (setting it to false made no difference)
- Device: Logitech MX Master 3S, LE, static random address, bonded
with LE Secure Connections (LTK plus IRK). It reconnects using
directed advertising (event type 0x0015) to the host's public address.

What happens:
1. A client starts discovery. We hit it with Chromium's FIDO hybrid
("use a phone") passkey dialog, which calls
SetDiscoveryFilter(Transport=le) then StartDiscovery and holds the
session while the dialog is open. We also hit it with a Quick Share
client (Packet) that holds an interleaved BR/EDR+LE session for as
long as it runs.
2. While the session is open, the kernel scans with: Own address type
Random (0x01), Filter policy Accept all (0x00), Active.
3. The mouse disconnects (idle sleep, 0x13, or a power cycle). When it
wakes, the host never reports a single advertisement from it, directed
or otherwise, even though thousands of advertisements from other
devices are reported in the same window. With these two clients the
device stays disconnected for as long as the session lasts. One
episode lasted about 24 hours, until the session was ended. (A plain
`bluetoothctl` scan only delays it; see below.)
4. The moment the discovery session ends, the kernel switches back to
Own address type Public (0x00), Filter policy Ignore not in accept
list (0x01), Passive. The next directed advertisement from the mouse
is reported, and it connects and encrypts within about 1 s.

Controlled runs (timestamps from btmon and the kernel log):
- Run 1: 20:01:55 discovery starts (Chromium passkey dialog opened).
The mouse is power-cycled and stays disconnected. 20:03:21 the dialog
is closed and discovery stops. 20:03:22 the mouse is reconnected
(logitech-hidpp bound).
- Run 2: 20:07:51 discovery starts (dialog opened again). 20:08:16 the
mouse disconnects on a power cycle (0x13). No report from its address
while the dialog stays open. It reconnects as soon as the dialog is
closed.

Those were only the two scan configurations seen across the whole evening.

Likely mechanism (inferred, not verified in source):
With scanning filter policy 0x00, the controller only reports a
directed advertisement if TargetA matches the scanner's own address.
During discovery the scanner's own address is random, while the device
directs its advertisements to the host's public identity address. So
the controller drops them, and the kernel's pending LE connection for
the bonded device never fires. Outside discovery, the scanner uses the
public address with the accept list, and the same advertisements are
accepted.

Expected:
A bonded device on the auto-connect list should still be able to
reconnect while another client runs discovery. Some options: keep
using the public (identity) address as the own address while there are
pending LE connections, use an extended filter policy that accepts
directed advertisements to the identity address, or interleave a
passive accept-list scan with discovery.

Plain bluetoothctl behaves differently:
With bluetoothctl (menu scan, transport le, back, scan on), bluetoothd
leaves an idle gap of about 5 s between discovery rounds. During each
gap the kernel returns to the Public / accept-list passive scan. The
device's directed advertisement was caught in one of those gaps and it
reconnected after roughly 20 s (gaps at 20:27:21 and 20:27:36;
ADV_DIRECT at 20:27:36.24; encrypted at 20:27:37). With the Chromium
FIDO client and the Quick Share client, rounds ran back to back every
~10.75 s with no gap, so the device never got back in until the
session ended. Both the Chromium client and bluetoothctl set only
Transport=le in SetDiscoveryFilter, so we don't know what makes
bluetoothd restart one immediately and pause on the other. So the drop
of directed advertisements during each discovery round seems to be the
core issue; whether a user notices it depends on whether the client's
rounds leave gaps.

Happy to provide btmon captures (with keys stripped) or test patches.

Thanks,
Shaya


Send me secure, encrypted emails by using my public key (key id:
0x1ECE2441). Fingerprint: 0C3684D38DF35A2D09188F099D8BDB271ECE2441
