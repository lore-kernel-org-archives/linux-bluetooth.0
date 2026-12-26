Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.73.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293008;
	b=Efie+lAijm9RBHU/69vcCApxgzbIyArgGR5OWBLx/1N2sT8jWeh7GCC3sLmPatZTTpET
	 9BKedDRzABDTzXpU70AZ2XQvM4N/PmfX6faQxUO8Gzd1TaxB35kQDZoCliCcz0a2ckrHz
	 RwxCJt91kzUgCTdhbKqZnfOESIhZNaPF+iJugQHUJTeYIVhQMyAqyMM5MoLRMYZHTj8E9
	 7gcMGCkYXqZ/xicS7evdMTNqLs6LbinVLzM/BMNERllguaEAZQZ/ceAUs5o4GzilIiq3a
	 AB4hSRxcV88+BMXcMKj/aRziVuHRT2j0aq6F1lXIMF1Tres4ZsS6+Mo/isOczWgaG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293008;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Message-Id:Date:
	 To:X-Mailer:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=mnMO//bdR6RxkBvUtoIPdSpYnl3pw9sZsAk/1AwFDik=;
	b=4X2z+s1ceK6OXQtp44KRAdlswzKMwWjZsTMtj+rX+OVO9RyMtB27+lp5QY/TvjYdpLjl
	 YbhYbugk9wN7C8NdXKmWE84TpgeanIPL82A8XCX2b4A+sy6AutzKx6gAT9aKTr7SnZadA
	 qWgNQaNpNozgS5hJf8D8usmJh+8B2+DWmx04uETFK9NASbEbai7R4+xv7FvXHPCUCcs6T
	 TemYKg7PR4i+pBYTLk3Km+PLfoGlOVEDPhqWVOB8PDlr/vZTkp4LrcmxywZz4B2ZTDAjH
	 iAlYwHbFo8L8T7ot0wc+AHuKb6WDwpQz1JiNAVcpi8zriFmNAAhE1R7S8FXr7JQC+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tawheed.cc;
	spf=pass smtp.mailfrom=tawheed.cc;
	dkim=pass header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b="QNVPH/12";
	arc=none smtp.remote-ip=57.103.73.215
Received: from outbound.ms.icloud.com (ms-2001i-snip4-4.eps.apple.com [57.103.73.215])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA79606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 13:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=QNVPH/12
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-6 (Postfix) with ESMTPS id 65179180015E
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 13:50:05 +0000 (UTC)
X-ICL-RepId: 01a2b29d-a3fb-7c01-adc6-38be814a4908
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tawheed.cc; s=sig1; t=1798293007; x=1829829007; bh=mnMO//bdR6RxkBvUtoIPdSpYnl3pw9sZsAk/1AwFDik=; h=Content-Type:From:Mime-Version:Subject:Message-Id:Date:To:x-icloud-hme; b=QNVPH/12ay9OPOplUZfQl9fA5LdIAGXcKSed/qUGnF2M8s2W675a/h1UxXmZhShprQPGFLXuEYBIdM2c6ddmXVjYHP4Fc+si5P9fmu7JfmzWhJRvo9iXTRC+YaXoQJnDMwLBSzklcbCFEiw+sQ4+kr0sunjs593jB2aXvrNkawwlMPF2x7rk4ya80vecjwSPfnyqSDOhPBcMCsDWCgfl5EgoANVnayaqRkJng5lwoX8XqqrC8RzMWC7og3NLJNsUEfXuS7rEpXnUgxT8cUfh6Ks4KQM2SHYbuuPW5BSFMmipTHODv8GjZpajVDHmwFHArbSXyyp4PahGmEkxk2YXkw==
mail-alias-created-date: 1711150425226
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-6 (Postfix) with ESMTPSA id 981E018000E6
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 13:50:04 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Tawheed Makhdoomi <_@tawheed.cc>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: [PATCH BlueZ v2 2/2] test: functional: check the CCC restore in the HoG restart test
Message-Id: <98C5A6DC-D5FD-42A4-B002-804EC3778946@tawheed.cc>
Date: Sat, 26 Dec 2026 08:49:32 -0500
To: linux-bluetooth@vger.kernel.org
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-GUID: hUaHSl8-8vo7s9VqYzmHKLGpkNYseaRi
X-Authority-Info-Out: v=2.4 cv=Yrua1IYX c=1 sm=1 tr=0 ts=6b2fc60d
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=S9oidJ0X30WSrBQ5NySO:22 a=FA-zehY4sJW5-suU6EIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: hUaHSl8-8vo7s9VqYzmHKLGpkNYseaRi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX5JNUL7X2rrCS
 WFe492gUd2CN/LnEfqUcG2HSB0Ks22Rg6Zq/N3P5uTZ6CfuS6jFh29rhbzJvWNcWQJ9fm6dZuqK
 8ofxrTLsEvJ2bA/z2IHkOQidOpbzPsmhSq50OvuP8LamMmRDlyCX9BWm8WUea/8KSlqaXJ/Y8kt
 OIKfb9SVL5Ky7BTUKjMq8Zrt8HzswH1CWJPx8PcwH7HXPNBrHvLV5RxIkFOzl/hnAFGXcHRVJhd
 Z5LOvaYVI9hoRtPK/5kAP/qCWu9Qxa77iu8I+9VwfiNiraOyNBf05ZBBs6mceIPl9qp7ot6fviA
 OehMIIa7rKD4jN14px2QI63mC+PXa+hR1y4qF3xc16DY9MDhkOzKuc6fUpvacg=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX/RBXfJTrzg2B
 qoZ6Y4wxwV5XPENBhWhI12+YA0Magb43WtQh7P3WocMmvbZubWXdMNtaWgyZSAtVmOk2b4Hx+Qp
 3S/SBz0ejJ/pvMSEZ6N6dwHF+2fcaxI=
X-JNJ: AAAAAAABri/WJ4SuwaAYin2VpfMhma2Ox+7rIczCG8OIF8L3rLQ3vwu2cifg+DJSUhaVv/
 eu8w8WfOQ/DKbDQWkTP11cuqnBxxMagt6dRpub9q3moO9Nx/9YarlaSXGsrUKvhWGN/Htx
 GB1UxXEf++TNhJx3Cs3xgC06jfS42WKJD5jgJptCXap4nKAd0d3GYEcmN9PwyirDelkY9s
 ewfhT1B4Aj/j3dKnBW+Q6XOdgeGHVGVI3MutDK6DXf+lE+v1An+hJCQWbeXFotc5TIBhtI
 RV06H1vu+l5DW0kO7huBVHj6rou2Jy8wcwmpujpS23opQf1eLQnpZUedHNj7A5IaHQZkBj
 YOM0groQgJUM/eZsIEFEELGKI8E90r25MK2MRdxqoIpz1gVCUKOI59/J5NK/nUQltrr0Ga
 G4sO07JNICIorWdl7Uf+rb6k9z7k7q4/c01QCzP7yCtxJWTGhh60eXmJKMtPzwXKmyQb/d
 2Uh5jsjPN1UNuV7M3uUKg1ySYVWZr1A8OuGA+SlJy7+vRaV0T2oeYM7Ia0cgY9jSLCGgsl
 lPu9G5ts303w1J8hQyFZvbKxcgwR9R0MUweBQSO6uigXlCk8+d+XLVG08kaloPWhhu6TLu
 MHiTR3SMvLhav8aDdc8OunKzPlts4SSSiKWJSM1lEW3R0JpNn4T6msuUyiYDNAR5v5VbsO
 vk71mnhopTW7oKvol8vkxowqmVcq0rxXRDsdlg3Y+MM3rBU800qi3UcnmAHaw+32f22BjE
 LEikKrH/jgs8uIhpYs4n620NvF4IC/hCt734zKwQF2wom420P5N6SKiT5N3XyeLq5uJD9p
 hmZv6UtKrI1xOKEY6DaHMcKyO0Dn4xmKC8pAr3pkJFWJJ3ReiLq4iJrlWhy/cLak2VQjE9
 7iTT28IPspLUMduivk7DaHtrm7cvvIKbrgWOqbR9MCSCBZmt9jlVi6+LSK9eAefrKGwVLg
 LcVJJgvWuHXV7qxyyj6jDHImEGVbUS++5iVwyi+BpPAKWgKa6/64+xrrFTslWF8sDR+g8E
 U+ZKP+7WcrB6ckb/bRkKQq8A8rau/mTKHg9ffNUvMeGGcWwP3vQLq20bH1mnFn3KdAz8Bz
 djNNxyC1Kh0n911L6hS11hxOOoxzfhzSYSFXsAOA2/FjpBkj/6T6gayCa2sl6y+L7TNOXx
 Dc36QEcnl8DlJBOhbZazxQEXo1ZmQ8WgbfaWSSijh7P5+1gXQ2hTHJVDPx8dSZVJUlVLZU
 rLL60Te3pJsJlcvSBTRs4MvTJfJfSypwVgbgnf0rDh64VFy/nysCNA5dIce504q0WYS9wu
 epaRl6Bb2l0fRlwmZ7cxUQKk7s+Q==

=EF=BB=BFThe HID device is registered with bluetoothctl, which falls back to=

notifying with the Value property once its AcquireNotify socket is
closed, so test_hog_restart passes even if no new socket is acquired
after the reconnection.

Expect the HID device to be asked for a new socket, which fails without
"gatt-database: Restore app CCCs on reconnect".

Assisted-by: Claude:claude-opus-5-6
---
doc/functional-hog.rst      | 7 ++++---
test/functional/test_hog.py | 4 ++++
2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 1ec82c188..123a29386 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -329,7 +329,8 @@ test_hog_restart[keyboard|mouse]
   2. ``Device <host1 bdaddr> Connected: no``, then host0 connects to
      the HID device again on its own, as it is bonded and still
      advertising, and ``ServicesResolved: yes``.
-    3. ``Notify started``. The HID device does not report the
-       notifications being enabled again, as it keeps them enabled for
-       its bonded host.
+    3. ``Notify started``. The HID device keeps the notifications
+       enabled for its bonded host, and reports ``Notify sock
+       acquired`` again once it is connected, as the previous socket
+       was closed with the connection.
   4. Each report is notified to host0, in order.
diff --git a/test/functional/test_hog.py b/test/functional/test_hog.py
index 2817d891a..b129202e9 100644
--- a/test/functional/test_hog.py
+++ b/test/functional/test_hog.py
@@ -442,6 +442,10 @@ def test_hog_restart(hosts, hid, restart_bluetoothd):
    expect(ctl, f"Device {host1.bdaddr.upper()} Connected: no")
    expect(ctl, f"Device {host1.bdaddr.upper()} ServicesResolved: yes")

+    # The socket acquired for the previous connection was closed with it,
+    # so the HID device is asked for a new one
+    expect(device, rf"Attribute {LOCAL_REPORT} Notify sock acquired")
+
    # The HID device keeps the notifications enabled for its bonded host,
    # so they only have to be started on bluetoothctl to be printed
    ctl.send("gatt.select-attribute 2a4d\n")

