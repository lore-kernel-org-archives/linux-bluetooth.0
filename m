Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244419;
	b=bf+9eRIVpOOzN9JbnVY0WB7BnHnHBcdev115kQpsncfWsbXMTXn7U0wCO85aX2H7xEDi
	 4QukcOn/oQoF4fJ+1FRYNWlUl+W7HOd3cvRUPpcYQsYe0/8ZxbMQAYODXOKqGjRfHvi4a
	 sZeaeWw/slfE+weMUxmSQa3trLrRySAzcaBMRlEOQV3Pu/jTMhFtNSuFgqaOVs4E8ginN
	 3YnZ7cZhkCn7N6CLjKjpNHHYre8ErVWpXjdAkFy5CiTKxyesZaU+ziBcPzp9camDTz+FX
	 0TEr7onyRccapYvjz3XBJR8M2hqOzUqkcWsdDH3sd4JeG4rjVhyZnjVkHxFvCsItsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244419;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TUvAhM+JaGwJGt3cLs6Yn1l5a/NEDoa98r7Ibl3E1hI=;
	b=41We+CM7pYLXI27LE2I0WqCem7ZFhgkl2htdOvneJtpLnHoaZwAigqT13otHzsCT+xPD
	 orsS9HqxKx+5oW1bon9kBXT3j+2BydH6WhkjXgaCKBSAz6+403nqBiLLyxqyVLtZ6vX8l
	 +dGSy48XUtP00AcC2uAun/yWSkJLVbS+e5yuSCK6mweHmYqtDEFHdEdrUxw9XwmUY49rb
	 iau1xdfdoSPSKgPZbwe49+TO9QxmJvPkaNEaiOmxN6CO3JeAdzhqLXtCFtiasdXVFwSYj
	 XKfts1N5izde8WznWONvfLlKUULaDSr3hCjhF+SCmCT251ggtbp9mVND5xwCuvrIwtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=pbxIPqb1;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2BE606A32E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2BE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=pbxIPqb1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797244416; x=1797503616;
	bh=TUvAhM+JaGwJGt3cLs6Yn1l5a/NEDoa98r7Ibl3E1hI=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pbxIPqb1p7eOd8oODwpEf2DkzSnZAUa4y/pai9tYzb4Mn1dxIHf7/ddU7KYaC1wdh
	 eiQQh995muGPlZDOI6ep4KtyPHOauGbaJek4qwcbJUYdK3Ye7IV/pN6/vvgQ31Dcpd
	 iHkZcA95YYW4+quPVZvJQjPnk8IGHLpACYD/9hhEO87pyBMuR7IxjwtR9njaoFtWeI
	 DN8HKp0n0Fy48DWkwG7VC1yZIzLtdZclOVJM4+ShDgPEbZoyIyuPvKeeIEx21f/Rjt
	 tNUP1zx8gpmZSyntZwR3PPb8UBiTFuKBOL3v5QhEVGbtPA+RTIJZWl+odl7akN9rjO
	 WwCM1uLHXkJVA==
Date: Mon, 14 Dec 2026 10:33:32 +0000
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
From: KonaeAkira <konaeakira@pm.me>
Subject: [REGRESSION 6.6 -> 6.12] HFP/SCO fails with EINVAL on Intel 8087:0a2a; Enhanced Setup Sync Conn rejected with 0x12, no parameter fallback
Message-ID: <vbUKNqRtB0BZ2bH7cQImPtJ3sYGOwQRMdvfzsx7cvqkMJCrnIMvu5eKRZqMIMpfdNGJs7x2DwFdM2RQQlTVISwMhjV0ELNLPwjWH1py7BFI=@pm.me>
Feedback-ID: 224237938:user:proton
X-Pm-Message-ID: 70b7519a3bb3f428c58731d1df654270d3056dbc
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

I apologize for the entirely AI-generated report because I have almost no c=
lue as to what any of this means.

Bluetooth headset microphones (HFP/SCO) stopped working on my machine somew=
here
between 6.6.164 and 6.12.121. Playback over A2DP is unaffected; only the
synchronous connection fails. The problem is still present in 7.4-rc6.

I have bisected by kernel release and captured HCI traces.


## Hardware / software

Controller:  Intel, USB 8087:0a2a at 1-2.1 (12 Mbps, full speed)
             HCI 4.2 (0x8), Revision 0x1100, LMP 4.2 (0x8), Subversion 0x11=
00
             Manufacturer: Intel Corp. (2)
             SCO MTU: 96:6, ACL MTU: 1021:4
             Features: 0xbf 0xfe 0x0f 0xfe 0xdb 0xff 0x7b 0x87
             (byte 2 =3D 0x0f -> CVSD + transparent SCO;
              byte 3 bit 7 -> eSCO EV3; byte 4 -> EV4, EV5)

  Bluetooth: hci0: Legacy ROM 2.x revision 5.0 build 25 week 20 2015
  Bluetooth: hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.8.10-fw-2=
2.50.19.14.f.bseq
  Bluetooth: hci0: Intel BT fw patch 0x43 completed & activated

Peer:        Sony WH-CH520, 14:06:A7:86:54:BC
             Advertises Headset, Handsfree, Headset HS, plus A2DP
Userspace:   BlueZ 5.86, PipeWire 1.6.6, WirePlumber 0.5.14 (native HFP bac=
kend)
Distro:      NixOS 26.05, x86_64, AMD host

Userspace is identical across every kernel tested. Only the kernel changed.


## Bisect by release

  6.1.194    works
  6.6.164    works
  6.12.121   FAILS
  6.18.67    FAILS
  7.3.8      FAILS
  7.4-rc6    FAILS

So the regression is between 6.6.164 and 6.12.121, and it is not fixed in
mainline as of 7.4-rc6.


## Symptom on a failing kernel

The HFP service-level connection succeeds (RFCOMM is up, AT commands and
indicators flow). Only the SCO socket fails. From the PipeWire bluez5 nativ=
e
backend at debug level:

  sco_acquire_cb: transport 0x...: enter sco_acquire_cb
  sco_do_connect: transport 0x...: enter sco_do_connect, codec=3DMSBC
  sco_create_socket: transparent=3D1
  sco_do_connect: transport 0x...: doing connect
  rfcomm_send_reply: RFCOMM >> +CIEV: 2,1
  sco_ready: transport 0x...: ready
  sco_ready: transport 0x...: acquire failed: Invalid argument (-22)
  sco_event: transport 0x...: SCO socket error: Invalid argument (-22)

connect() is accepted, then the socket errors asynchronously with EINVAL ab=
out
one second later.

`hciconfig -a` shows sco:0 in both directions across the whole boot while a=
cl:
counters climb normally, and recording from the node yields exact zeros (pe=
ak 0,
rms 0 over an 8 s capture), not a faint signal.


## HCI trace, FAILING kernel (7.3.8)

  < HCI Command: Enhanced Setup Sync.. (0x01|0x003d) plen 59
          Handle: 256
          Transmit bandwidth: 8000
          Receive bandwidth: 8000
          Transmit Coding Format:  Codec: CVSD (0x02)
          Receive Coding Format:   Codec: CVSD (0x02)
          Transmit Codec Frame Size: 60
          Receive Codec Frame Size: 60
          Input Coding Format:     Codec: Linear PCM (0x04)
          Output Coding Format:    Codec: Linear PCM (0x04)
          Input Coded Data Size: 16
          Output Coded Data Size: 16
          Input Data Path: HCI
          Output Data Path: HCI
          Input Transport Unit Size: 0
          Output Transport Unit Size: 0
          Max latency: 10
          Packet type: 0x0380
          Retransmission effort: Optimize for power consumption (0x01)
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
          Status: Invalid HCI Command Parameters (0x12)

Those parameters are the standard S3 preset, esco_param_cvsd[0] =3D
{ EDR_ESCO_MASK & ~ESCO_2EV3, 0x000a, 0x01 }, where
EDR_ESCO_MASK & ~ESCO_2EV3 =3D=3D 0x0380. Nothing unusual is being requeste=
d.


## HCI trace, WORKING kernel (6.6.164)

  < HCI Command: Enhanced Setup Sync.. (0x01|0x003d) plen 59
          Handle: 256
          Transmit bandwidth: 8000
          Receive bandwidth: 8000
          Transmit Coding Format:  Codec: Transparent (0x03)
          Receive Coding Format:   Codec: Transparent (0x03)
          Transmit Codec Frame Size: 60
          Receive Codec Frame Size: 60
          Input Coding Format:     Codec: Transparent (0x03)
          Output Coding Format:    Codec: Transparent (0x03)
          Input Coded Data Size: 16
          Output Coded Data Size: 16
          Input Data Path: HCI
          Output Data Path: HCI
          Input Transport Unit Size: 1
          Output Transport Unit Size: 1
          Max latency: 13
          Packet type: 0x0380
          Retransmission effort: Optimize for link quality (0x02)
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
          Status: Success (0x00)
  > HCI Event: Synchronous Connect Complete (0x2c) plen 17
          Status: Success (0x00)
          Handle: 257
          Link type: eSCO (0x02)
          Transmission interval: 0x0c
          Retransmission window: 0x06
          RX packet length: 60
          TX packet length: 60
          Air mode: Transparent (0x03)

10141 SCO data packets follow and the microphone captures audio normally.


## Caveat on the trace comparison

These two traces differ in two variables, not one: the failing capture is f=
rom
7.3.8 and requested CVSD, while the working capture is from 6.6 and request=
ed
mSBC/transparent. I want to be explicit that I have not isolated a single f=
ield.

What I can say is that on 6.12.121, 6.18.67 and 7.4-rc6 the userspace side
requested mSBC with transparent=3D1, the same codec that succeeds on 6.6, a=
nd
still failed with EINVAL. I did not capture HCI traces on those kernels, on=
ly
the PipeWire-level error, so I cannot confirm what parameters they put on t=
he
wire. If an HCI trace from a failing kernel during an mSBC attempt would be
useful, I can produce one.


## Secondary observation: no parameter fallback on Command Status

Whatever the root cause of the 0x12, the kernel makes exactly one attempt. =
The
S3 -> S2 -> S1 -> D1 -> D0 fallback over esco_param_* is driven by the
Synchronous Connect Complete event, so a rejection arriving as Command Stat=
us
means that event never fires and the ladder is never walked. The trace show=
s a
single Enhanced Setup Synchronous Connection, then BlueZ giving up five sec=
onds
later with +CIEV: 2,0.

This controller may well accept a weaker preset (D1 uses HV3 with max laten=
cy
0xffff) but it is never offered one. Retrying on a Command Status error loo=
ks
like it would make this class of failure recoverable regardless of which co=
mmit
caused the parameters to change.


## Also seen on the working kernel

Not a regression and not fatal, but visible on 6.6.164:

  Bluetooth: hci0: corrupted SCO packet            (38 over 4 sessions, ~0.=
4%)
  Bluetooth: hci0: SCO packet for unknown connection handle 257   (at teard=
own)

The corrupted packets cluster at the start of each SCO session, and the unk=
nown
handle appears to be a teardown race. Audio is unaffected in practice.


## Reproduction

  1. Pair a HFP-capable headset, connect, confirm A2DP playback works.
  2. Open the HFP source so the profile switches to headset-head-unit,
     e.g. pw-record --target <bluez_input node id> /tmp/t.wav
  3. On <=3D 6.6: audio is captured, hciconfig shows sco: counters climbing=
.
     On >=3D 6.12: the capture is all zeros and sco: stays 0.

Capture notes for anyone reproducing: use `btmon -w file` rather than pipin=
g
btmon, since piped output is block buffered and can leave an empty file, an=
d
verify only one btmon instance is running. Two writing the same path will
truncate each other. PipeWire's log level can be raised live with
`wpctl set-log-level 4`, no daemon restart needed.

Happy to run a commit bisect across 6.6..6.12 or test patches.

Thanks,
Akira
