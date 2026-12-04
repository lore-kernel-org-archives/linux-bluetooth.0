Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404371;
	b=ZKecplrQ4b5epeM5alL3dqOwNdp8Vv2jRW6wKRvRQ877oy/8jU9mxMJyWKNaiEsgEwmF
	 Uk890UHwQjUMtUWnPKH25ceJsWVZgf4boK58ZeYsrQUh8+6RRygNtZhp5Zh0GKskwSIMX
	 4cnnQ6pAYUbXxTEKpTTbAhcDpgxx0cKjve7GvumUboh5buQq8ZnM0CQlrPdHkfHskMI3V
	 7ErOpba2RWHciNyVABCa17zD1AF+KFlNY54LrB8VRfk6YYg33SUwb5YxcMb47Jpqd05L6
	 z+JH4Ux0seAxx0FqQDlB+2jCvw9J4i05aWGq+mFmB0i+wLfJXe/U4ZyjPJvjOItm1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=QEymlqIOCg+g7+hvb59l7ce0Q1fuPpEKb3LmcW1rUQI=;
	b=YzMI1oIOPp6pLczVWhYsNPo4aaYlqUW/LKUhqsiP6UTea56FpTyVnBaOI2Mqi3sTeeCJ
	 POl39LctyD63+nu5rhd4h5KSEXkJnINtnUoHSdv6XGtRbFkJ8sWs/bYRtO6dmdJ4J+exH
	 MRezfSt7BhVAlQIypYAm3u48gEi33yPoz8c7hPtdI5T7v1elNi2p/x7ZWcCDGZiT0WnTa
	 9dCLZs/c9enGEtydAiwDn2lPSSsq/hHBGqVExBAEL1yqh+IpLZuFhHbmrsK8vpKEB+qKj
	 XdPy2cq5bh8nAlT9ObrhW15o8px3CudQ6JBwmJNUFOnKyceoGcb3dMn0LB10AihXmfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1vlZEb5;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CEB606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 17:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1vlZEb5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so790353a91.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 09:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404370; x=1797009170; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QEymlqIOCg+g7+hvb59l7ce0Q1fuPpEKb3LmcW1rUQI=;
        b=E1vlZEb5HxQ5Fyzzz7qKsdiIdsjUWNACsfvSBhkdMNZAPv8ehyQO5MYL/uzQjjnH+N
         2P7TeQZCZSuk0MZZk2Pxy4EuUPGAXIpENierqnbSCj8c9zve7ORyfBZz9H4UJHXrnb+Q
         XvS5JUu+22xVWMILRP3kpe7i0XaIQpqqg/qDE9s6/Ii7aco2t27NH032Z2xKEbRyucnz
         IMTMJwtwT9xmRgxAsycDKUfuF2A68yAL8df6VDxv+cs0pI4WWd4A+w60OSM+CvF9pGy1
         btfIejdhnGNyIgseAy/BGzTAMLx1kVL1FvYturzc9nK+rKbOrE+Min7dpvuiy6BdOimd
         QiBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404370; x=1797009170;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QEymlqIOCg+g7+hvb59l7ce0Q1fuPpEKb3LmcW1rUQI=;
        b=15nk36UYktq6x6RZgOtK3T/1HkrOHepr0DRf+WG4DU5dzlDBJ1K7XHRqNTZQO0AvvY
         5HxSpfEN6BDDLp/7muOEs+JoCrRQhyWk3RlEsTFyMN+6BG4sYjEcWWysCM+eXTMhAS5x
         lkiKfqSnuhhzFNnJtaE0rTQDzUljHrUhv3kbe3gSxtfTdibBuJf+bI18coJmg2/4u7Qg
         qh8nSQpmsuiDPSZ250fPqoL4573lkFrevdYxZDRigrOJrm4EYO1Hg0KSzrgor0z8TFme
         dusJRaO3XkjM83yU/w4enAoQugkbShT5ShQoyeOjqsFYDr/1GIbTuIEhJTQtt5UktMST
         W+MQ==
X-Gm-Message-State: AB4q+uGpmo5i3xbziYe6BQBQDAwv2dWnudotjxpLGVd82ABRSjIJMebI
	roc8s80DKq3z6CWKj6MAPfzCYfv/Zp3GIIH8Gblwywxy8AIcFsC/r7CnBfeweQ==
X-Gm-Gg: AZFdTZe53pdAC4Ue69CWIEyo/pcV/o3KxnygJQCoEpRyrcyeQTpX3jqgcrampG/T+bW
	U6NBQm36nJOzcn3yfMkh07jM0ivSLP12IvED9svTdkcWAwY9ADQ/O5l1PBLFTcjao3/hwT4lL5D
	h+zx1Ygn6Ih1OaI75Iwd+o9GK1jHVwFCS6eDqvugrw+KBvAMwBy7LC6gSTe8mPW7rfPG+mJzE6e
	/irxESje+9az2Oa0+hIYZeCLzSxcb41BsYmBs61yxGTOB1GBzIpcYjit21GQO3o5wlrVa6C8kYu
	03Ji1+yAJTrxfrkHKXaO9pC2uAcRPNjygP8qFzB18Wg89k671fH3wea4g8gU67H2XCac5Y6xoi/
	6WR60IQnchdjC8IpQcxQ64fcOszYLmWds3+VxD7LT3fshrGnZUddzPIgmGC97uZVjI0sRAJft92
	h9mPHtFlij7XQR+wPGxVl55EuqCddQnLS54w47FYyPL2EMbRQqBLrALJHbwKot420VQ4IS9jF4T
	8Q1w+IUygW8q6iLIj1uoBWE9PjJvugFwxntNtQ6TpcAUbrCHguMK8V3TNTSy5c=
X-Received: by 2002:a17:90b:1d45:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b5e065393emr2268268a91.19.1796404370527;
        Fri, 04 Dec 2026 09:12:50 -0800 (PST)
Received: from [172.17.0.2] ([4.149.246.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1951650b3a.48.2026.12.04.09.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:12:49 -0800 (PST)
Message-ID: <6b12f491.e8e3c830.3153ef.6753@mx.google.com>
Date: Fri, 04 Dec 2026 09:12:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7306172683299727808=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: monitor: Add an OBEX protocol decoder to btmon
In-Reply-To: <20261204160416.1254097-2-frederic.danis@collabora.com>
References: <20261204160416.1254097-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7306172683299727808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232220/

---Test result---

Test Summary:
CheckPatch                    PASS      3.17 seconds
GitLint                       PASS      1.09 seconds
BuildEll                      PASS      16.85 seconds
BluezMake                     PASS      240.85 seconds
MakeCheck                     PASS      13.92 seconds
MakeDistcheck                 PASS      126.08 seconds
CheckValgrind                 PASS      297.44 seconds
CheckSmatch                   WARNING   247.30 seconds
bluezmakeextell               PASS      79.96 seconds
TestFunctional                PASS      1056.61 seconds
IncrementalBuild              PASS      299.61 seconds
ScanBuild                     PASS      894.58 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
monitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structuresmonitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structures


https://github.com/bluez/bluez/pull/2982

---
Regards,
Linux Bluetooth


--===============7306172683299727808==--
