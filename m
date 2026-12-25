Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192983;
	b=NVNyu3ysCZ6iuEu7S0Gxg45OPAHWrtKB9cn9+qaTT8WNbNWdEB9LnQFQd1vCU0S6xXxf
	 2gKMJIAcn9cy1tu4UQesVR3by68Pi/fwNReyMObjZBizX7xugVGxW5Xf2YRTIrzr/H2qd
	 HOR4H/lmlEsx9l3bE1PDEvfiZgJUwPP4RSUaP6l2tKty2tj+hFu+31Emz5Zoje+jxUyZ6
	 cnROyOiO5Vy5uuSQ74tf0L2Cljza0DajFyGroW6YyMMxAwNvujkpzixUhmtUIk4EoPrXU
	 KDiZrdz9NuntKkNroT10KlD07RSKaqgoPewnL7XAseQB/eWkMtoWnQDsk45Q27+xtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192983;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=fY5lpXlwGrIOJxkj0QejgtgIbHPPu4HO1njOPL/FDBc=;
	b=L9ktzcrHvOa5WoqiUGwHC8vBKM6OyEFPnP8HaQpNbmxUdzBlsVn1GkIL4ntgonRXRtDz
	 GO9HZn5SFVLiOlZGc/KCWfpiokUGCvdnZVictXzA3FTC8WPOI6j5SqdpY5kdOF+z9AeMY
	 3UeFDh+K2DUkxHEAFjMz3HBDDaUfEnzJ87wZPwQltrdCJiSYcQW3vj7ovDZGo215LiikM
	 z9Ays3NcmF82FvlnG35p892pUjYzPHnVaKW3l4WBRCAdLrX0bHqx5HpxbEuOvsQfEOWmK
	 d0Lc/rJLzmNQUxVIPeUgisEoqlzNN0TW2m56bDBiOy6e05vplgOR40i8XKwIi9tVs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbAXys0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713C6606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 10:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbAXys0+
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0D9B61F000D9
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 10:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192983;
	bh=fY5lpXlwGrIOJxkj0QejgtgIbHPPu4HO1njOPL/FDBc=;
	h=From:To:Subject:Date;
	b=IbAXys0+5kaUXAQy/HCEQkkESzXuA98MlVzZ0auNiQshZZwmipCCBdML7Wk+LegZg
	 xgIc7uOreR9e9pn7Nxdu1vvWxjDlRPLZe8SK9qduppfZzJ+sO1Uus7q2xy8Ih9qFqX
	 sKOP+YxRwlqxhirIxO1YSQ2yCJhB9aOUnZmDlXhEvCS4V3/EZz9B/hvBOMZAvlKMZK
	 qd1LVuhAKQgg9uguDRLaQbeV9aIqpvHQo2/n8bHFdpmOTp6yxirXdogufhLci9mevI
	 HUVci8+tLizR2e7rgWap1S4QSGSgJ4ETw5AA4qJn0+ZXZN+t+XP3hWHVrfCF+MTuzM
	 AyCM4V/Z+KtnA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 09A6E240069E; Fri, 25 Dec 2026 10:03:03 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222482] New: MediaTek MT7922 (0489:e0d8) fails BR/EDR inquiry &
 paging on clone DualShock 4
Date: Fri, 25 Dec 2026 10:03:02 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: ihalim.me@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222482-62941@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222482

            Bug ID: 222482
           Summary: MediaTek MT7922 (0489:e0d8) fails BR/EDR inquiry &
                    paging on clone DualShock 4
           Product: Drivers
           Version: 2.5
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Bluetooth
          Assignee: linux-bluetooth@vger.kernel.org
          Reporter: ihalim.me@gmail.com
        Regression: No

Hi,

I'm trying to pair a third-party/clone DualShock 4 controller
(41:42:7D:4C:5C:BB, "Wireless Controller", BR/EDR, class 0x000508, Limited
Discoverable) with a MediaTek MT7922 Bluetooth adapter on Fedora 45. The sa=
me
controller connects fine to my Android phone and a Windows desktop.

Hardware / software: Kernel 7.3.9-300.fc45.x86_64, BlueZ 5.88, adapter
0489:e0d8 (MediaTek MT7922), firmware mediatek/BT_RAM_CODE_MT7922_1_1_hdr.b=
in
(BT HW ver: 0x7922, SW ver: 0x008a, Build Time: 20261027203403).

bluetoothctl scan bredr never finds the controller in pairing mode (rapid
double-flash, phone BT off). Turning off 2.4 GHz Wi-Fi, disabling btusb
autosuspend (enable_autosuspend=3Dn), and doing a full cold boot didn't hel=
p.
Another BR/EDR device nearby (50:E4:78:EE:40:E1) does show up occasionally.

Bypassing BlueZ and sending raw HCI Inquiry commands returns Command Status:
0x00 (OK) and Inquiry Complete: status=3D0x00, found 0 device(s) for both L=
IAC
(0x9e8b00) and GIAC (0x9e8b33).

Direct paging with hcitool to 41:42:7D:4C:5C:BB fails with Status: Page Tim=
eout
(0x04). Once it briefly formed an ACL link (handle 3840 state 2), Read Remo=
te
Supported Features returned all zeros and Authentication Requested failed w=
ith
Unknown Connection Identifier (0x02).

(Side note: hcitool inq --iac=3Dliac in BlueZ 5.88 actually sent 0x9e8b33 G=
IAC
instead of LIAC.)

Happy to attach a btsnoop trace or any other logs if helpful.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
